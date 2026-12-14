import 'dart:convert';
import 'dart:io';

import 'package:clinical_examination/core/constants/app_constants.dart';
import 'package:clinical_examination/core/content/content_bundle_registry.dart';
import 'package:clinical_examination/core/content/content_bundle_source.dart';
import 'package:clinical_examination/core/content/content_importer.dart';
import 'package:clinical_examination/core/content/content_seeder.dart';
import 'package:clinical_examination/core/content/content_sync_service.dart';
import 'package:clinical_examination/core/content/models/content_bundle_dto.dart';
import 'package:clinical_examination/core/content/supabase_content_bundle_source.dart';
import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';
import 'package:clinical_examination/features/progress/data/datasources/progress_local_datasource.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

class _MemoryBundleSource implements ContentBundleSource {
  _MemoryBundleSource(this.bundles);

  final List<ContentBundleDto> bundles;

  @override
  Future<List<ContentBundleDto>> loadBundles() async => bundles;
}

class _FakeRemoteSource implements RemoteContentBundleSource {
  _FakeRemoteSource(this.bundles);

  final List<ContentBundleDto> bundles;
  int manifestCalls = 0;
  final List<List<String>> requestedIdBatches = [];

  @override
  Future<List<RemoteBundleManifestEntry>> fetchManifest() async {
    manifestCalls++;
    return bundles
        .map((b) => RemoteBundleManifestEntry(id: b.id, version: b.version))
        .toList();
  }

  @override
  Future<List<ContentBundleDto>> fetchBundlesByIds(List<String> ids) async {
    requestedIdBatches.add(List.of(ids));
    return bundles.where((b) => ids.contains(b.id)).toList();
  }
}

void main() {
  late AppDatabase db;
  late List<ContentBundleDto> bundles;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    bundles = [];
    for (final path in AppConstants.bundledContentAssets) {
      final raw = await File(path).readAsString();
      bundles.add(
        ContentBundleDto.fromJson(jsonDecode(raw) as Map<String, dynamic>),
      );
    }
  });

  tearDown(() async {
    await db.close();
  });

  test('seeds all per-system bundles once and skips duplicate versions',
      () async {
    final seeder = ContentSeeder(
      source: _MemoryBundleSource(bundles),
      importer: ContentImporter(db),
      registry: ContentBundleRegistry(db),
      clock: const AppClock(),
    );

    final firstRun = await seeder.seed();
    expect(firstRun, isA<Success<int>>());
    expect((firstRun as Success<int>).value, 6);

    final secondRun = await seeder.seed();
    expect(secondRun, isA<Success<int>>());
    expect((secondRun as Success<int>).value, 0);

    final systems = await db.select(db.clinicalSystems).get();
    final examinations = await db.select(db.examinations).get();
    final steps = await db.select(db.examinationSteps).get();
    final signs = await db.select(db.clinicalSigns).get();

    expect(systems.length, 6);
    expect(examinations.length, greaterThanOrEqualTo(15));
    expect(steps.length, greaterThanOrEqualTo(25));
    expect(signs.length, greaterThanOrEqualTo(7));
  });

  test('progress ignores orphaned completions for removed steps', () async {
    final seeder = ContentSeeder(
      source: _MemoryBundleSource(bundles),
      importer: ContentImporter(db),
      registry: ContentBundleRegistry(db),
      clock: const AppClock(),
    );
    await seeder.seed();

    final progressDatasource = ProgressLocalDatasource(
      db: db,
      clock: const AppClock(),
    );
    await progressDatasource.recordExaminationVisit('cvs_general');
    await progressDatasource.toggleStepCompletion(
      examinationId: 'cvs_general',
      stepId: 'cvs_general.prep.introduction',
    );
    // Simulate a completion left behind after a step was removed in an update.
    await progressDatasource.toggleStepCompletion(
      examinationId: 'cvs_general',
      stepId: 'cvs_general.removed_step',
    );

    final overall = await progressDatasource.fetchOverallProgress();
    expect(overall.completedSteps, 1);
    expect(overall.recentExaminations.first.completedSteps, 1);
    expect(overall.recentExaminations.first.totalSteps, greaterThanOrEqualTo(25));
  });

  test('2-step remote sync skips payload fetch when versions match and fetches only stale IDs',
      () async {
    final importer = ContentImporter(db);
    final registry = ContentBundleRegistry(db);
    const clock = AppClock();

    // Seed initial bundled versions into local SQLite.
    await ContentSeeder(
      source: _MemoryBundleSource(bundles),
      importer: importer,
      registry: registry,
      clock: clock,
    ).seed();

    // 1) Remote has the exact same versions -> 0 payloads downloaded.
    final sameRemote = _FakeRemoteSource(bundles);
    final syncUpToDate = ContentSyncService(
      client: null,
      remoteSource: sameRemote,
      importer: importer,
      registry: registry,
      clock: clock,
    );
    final upToDateResult = await syncUpToDate.syncFromRemote();
    expect(upToDateResult, isA<Success<int>>());
    expect((upToDateResult as Success<int>).value, 0);
    expect(sameRemote.manifestCalls, 1);
    expect(sameRemote.requestedIdBatches, isEmpty);

    // 2) Bump version of only the first bundle -> only that 1 ID is fetched.
    final bumpedFirst = bundles.first.copyWith(version: bundles.first.version + 1);
    final updatedRemote = _FakeRemoteSource([bumpedFirst, ...bundles.skip(1)]);
    final syncUpdated = ContentSyncService(
      client: null,
      remoteSource: updatedRemote,
      importer: importer,
      registry: registry,
      clock: clock,
    );
    final updatedResult = await syncUpdated.syncFromRemote();
    expect(updatedResult, isA<Success<int>>());
    expect((updatedResult as Success<int>).value, 1);
    expect(updatedRemote.requestedIdBatches, [
      [bumpedFirst.id],
    ]);
    expect(await registry.installedVersion(bumpedFirst.id), bumpedFirst.version);
  });

  test('prunes deleted examinations and clinical signs on bundle update and emits sync event',
      () async {
    final importer = ContentImporter(db);
    final registry = ContentBundleRegistry(db);
    const clock = AppClock();

    await ContentSeeder(
      source: _MemoryBundleSource(bundles),
      importer: importer,
      registry: registry,
      clock: clock,
    ).seed();

    final cvsBundle = bundles.firstWhere((b) => b.id == 'bundle.cardiovascular');
    expect(cvsBundle.examinations.length, greaterThanOrEqualTo(2));
    expect(cvsBundle.clinicalSigns.length, greaterThanOrEqualTo(2));

    final removedExamId = cvsBundle.examinations.last.id;
    final removedSignId = cvsBundle.clinicalSigns.last.id;
    final trimmedCvs = cvsBundle.copyWith(
      version: cvsBundle.version + 1,
      examinations: cvsBundle.examinations.take(1).toList(),
      clinicalSigns: cvsBundle.clinicalSigns.take(1).toList(),
    );

    final remote = _FakeRemoteSource([
      trimmedCvs,
      ...bundles.where((b) => b.id != cvsBundle.id),
    ]);
    final syncService = ContentSyncService(
      client: null,
      remoteSource: remote,
      importer: importer,
      registry: registry,
      clock: clock,
    );

    final emittedCounts = <int>[];
    final sub = syncService.onContentUpdated.listen(emittedCounts.add);

    final result = await syncService.syncFromRemote();
    expect(result, isA<Success<int>>());
    expect((result as Success<int>).value, 1);
    await Future<void>.delayed(Duration.zero);
    expect(emittedCounts, [1]);

    // Removed exam & sign are pruned from SQLite; other systems remain intact.
    final remainingExams = await db.select(db.examinations).get();
    final remainingSigns = await db.select(db.clinicalSigns).get();
    expect(remainingExams.any((e) => e.id == removedExamId), isFalse);
    expect(remainingSigns.any((s) => s.id == removedSignId), isFalse);
    expect(remainingExams.any((e) => e.systemId != 'cardiovascular'), isTrue);

    await sub.cancel();
    await syncService.dispose();
  });
}
