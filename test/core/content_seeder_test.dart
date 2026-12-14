import 'package:clinical_examination/core/content/content_bundle_registry.dart';
import 'package:clinical_examination/core/content/content_importer.dart';
import 'package:clinical_examination/core/content/content_sync_service.dart';
import 'package:clinical_examination/core/content/models/content_bundle_dto.dart';
import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';
import 'package:clinical_examination/features/progress/data/datasources/progress_local_datasource.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/sample_bundles.dart';

void main() {
  late AppDatabase db;
  late List<ContentBundleDto> bundles;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    bundles = buildSampleBundles();
  });

  tearDown(() async {
    await db.close();
  });

  test('2-step remote sync caches bundles in Drift and skips matching versions',
      () async {
    final importer = ContentImporter(db);
    final registry = ContentBundleRegistry(db);
    const clock = AppClock();

    final remote = FakeRemoteBundleSource(bundles);
    final syncService = ContentSyncService(
      client: null,
      remoteSource: remote,
      importer: importer,
      registry: registry,
      clock: clock,
    );

    // 1) First sync downloads all bundles into Drift SQLite.
    final firstRun = await syncService.syncFromRemote();
    expect(firstRun, isA<Success<int>>());
    expect((firstRun as Success<int>).value, 2);
    expect(await registry.hasAnyInstalledBundles(), isTrue);

    // 2) Second sync sees matching versions -> 0 payloads downloaded.
    remote.requestedIdBatches.clear();
    final secondRun = await syncService.syncFromRemote();
    expect(secondRun, isA<Success<int>>());
    expect((secondRun as Success<int>).value, 0);
    expect(remote.requestedIdBatches, isEmpty);

    // 3) Bump version of only Cardiovascular -> only that 1 ID is fetched.
    final bumpedCvs = bundles.first.copyWith(version: bundles.first.version + 1);
    final updatedRemote = FakeRemoteBundleSource([bumpedCvs, bundles.last]);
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
      [bumpedCvs.id],
    ]);

    await syncService.dispose();
    await syncUpdated.dispose();
  });

  test('prunes deleted exams, signs, and entire deleted systems without losing progress',
      () async {
    final importer = ContentImporter(db);
    final registry = ContentBundleRegistry(db);
    const clock = AppClock();

    final initialSync = ContentSyncService(
      client: null,
      remoteSource: FakeRemoteBundleSource(bundles),
      importer: importer,
      registry: registry,
      clock: clock,
    );
    await initialSync.syncFromRemote();

    // Record student progress including an orphaned step completion.
    final progressDatasource = ProgressLocalDatasource(db: db, clock: clock);
    await progressDatasource.recordExaminationVisit('cvs_general');
    await progressDatasource.toggleStepCompletion(
      examinationId: 'cvs_general',
      stepId: 'cvs_general.prep.introduction',
    );
    await progressDatasource.toggleStepCompletion(
      examinationId: 'cvs_general',
      stepId: 'cvs_general.removed_step',
    );

    // Trim 1 exam + 1 sign from Cardiovascular and delete Musculoskeletal completely.
    final cvsBundle = bundles.first;
    final trimmedCvs = cvsBundle.copyWith(
      version: cvsBundle.version + 1,
      examinations: cvsBundle.examinations.take(1).toList(),
      clinicalSigns: cvsBundle.clinicalSigns.take(1).toList(),
    );

    final syncUpdated = ContentSyncService(
      client: null,
      remoteSource: FakeRemoteBundleSource([trimmedCvs]),
      importer: importer,
      registry: registry,
      clock: clock,
    );
    final emittedCounts = <int>[];
    final sub = syncUpdated.onContentUpdated.listen(emittedCounts.add);

    final result = await syncUpdated.syncFromRemote();
    expect(result, isA<Success<int>>());
    expect((result as Success<int>).value, 2); // 1 deleted system + 1 updated bundle
    await Future<void>.delayed(Duration.zero);
    expect(emittedCounts, [2]);

    final systems = await db.select(db.clinicalSystems).get();
    final exams = await db.select(db.examinations).get();
    final signs = await db.select(db.clinicalSigns).get();
    expect(systems.map((s) => s.id), ['cardiovascular']);
    expect(exams.map((e) => e.id), ['cvs_general']);
    expect(signs.map((s) => s.id), ['sign.raised_jvp']);

    // Student progress stays intact and ignores orphaned step IDs.
    final overall = await progressDatasource.fetchOverallProgress();
    expect(overall.completedSteps, 1);

    await sub.cancel();
    await initialSync.dispose();
    await syncUpdated.dispose();
  });
}
