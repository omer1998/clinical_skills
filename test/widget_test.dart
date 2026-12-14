import 'dart:convert';
import 'dart:io';

import 'package:clinical_examination/app.dart';
import 'package:clinical_examination/core/constants/app_constants.dart';
import 'package:clinical_examination/core/content/content_bundle_source.dart';
import 'package:clinical_examination/core/content/content_seeder.dart';
import 'package:clinical_examination/core/content/models/content_bundle_dto.dart';
import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/di/service_locator.dart';
import 'package:clinical_examination/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FileBundleSource implements ContentBundleSource {
  @override
  Future<List<ContentBundleDto>> loadBundles() async {
    final bundles = <ContentBundleDto>[];
    for (final path in AppConstants.bundledContentAssets) {
      final raw = await File(path).readAsString();
      bundles.add(
        ContentBundleDto.fromJson(jsonDecode(raw) as Map<String, dynamic>),
      );
    }
    return bundles;
  }
}

void main() {
  setUp(() async {
    await configureDependencies(
      database: AppDatabase(NativeDatabase.memory()),
      contentBundleSource: _FileBundleSource(),
    );
    await sl<ContentSeeder>().seed();
    await sl<ThemeCubit>().load();
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets('navigates Home -> Library -> Cardiovascular -> Framework -> Step',
      (tester) async {
    await tester.pumpWidget(const ClinicalExaminationApp());
    await tester.pumpAndSettle();

    // Home screen shows welcome and featured Cardiovascular module.
    expect(find.text('Clinical Examination Learning'), findsOneWidget);
    expect(find.text('General cardiovascular examination'), findsOneWidget);

    // Switch to Library tab.
    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();
    expect(find.text('Examination Library'), findsOneWidget);
    expect(find.text('Cardiovascular'), findsOneWidget);

    // Open Cardiovascular system.
    await tester.tap(find.text('Cardiovascular'));
    await tester.pumpAndSettle();
    expect(find.text('Comprehensive examinations'), findsOneWidget);
    expect(find.text('Focused examinations'), findsOneWidget);

    // Open General cardiovascular examination.
    await tester.tap(find.text('General cardiovascular examination'));
    await tester.pumpAndSettle();
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Framework'), findsOneWidget);
    expect(find.text('Findings'), findsOneWidget);
    expect(find.text('Quick Revision'), findsOneWidget);

    // Switch to Framework tab and open the first step.
    await tester.tap(find.text('Framework'));
    await tester.pumpAndSettle();
    expect(find.text('Preparation'), findsOneWidget);

    await tester.tap(find.text('1. Hand hygiene and introduction'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Step 1 of'), findsOneWidget);
    expect(find.text('HOW TO PERFORM'), findsOneWidget);
    expect(find.text('Mark step completed'), findsOneWidget);

    // Toggle step completion.
    await tester.tap(find.text('Mark step completed'));
    await tester.pumpAndSettle();
    expect(find.text('Completed · Tap to undo'), findsOneWidget);

    // Navigate to next step.
    await tester.tap(find.text('Next step'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Step 2 of'), findsOneWidget);
    expect(find.text('Explanation and consent'), findsOneWidget);
  });

  testWidgets('Library search and Ready to study filter work', (tester) async {
    await tester.pumpWidget(const ClinicalExaminationApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ready to study'));
    await tester.pumpAndSettle();
    expect(find.text('General cardiovascular examination'), findsOneWidget);
    expect(find.text('Knee examination'), findsNothing);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'JVP');
    await tester.pumpAndSettle();

    expect(find.text('JVP assessment'), findsOneWidget);
    expect(find.text('Knee examination'), findsNothing);
  });

  testWidgets('Clinical Signs Library links to linked examinations',
      (tester) async {
    await tester.pumpWidget(const ClinicalExaminationApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Clinical signs library'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clinical signs library'));
    await tester.pumpAndSettle();

    expect(find.text('Clinical Signs Library'), findsOneWidget);
    await tester.ensureVisible(find.text('Raised jugular venous pressure'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Raised jugular venous pressure'));
    await tester.pumpAndSettle();

    expect(find.text('HOW TO IDENTIFY IT'), findsOneWidget);
    await tester.ensureVisible(find.text('JVP assessment'));
    await tester.pumpAndSettle();
    expect(find.text('JVP assessment'), findsOneWidget);
  });

  testWidgets('navigates to Clinical Sign directly from Findings tab',
      (tester) async {
    await tester.pumpWidget(const ClinicalExaminationApp());
    await tester.pumpAndSettle();

    // Open General cardiovascular examination from Home hero card.
    await tester.tap(find.text('Begin examination'));
    await tester.pumpAndSettle();

    // Switch to Findings tab and open a linked clinical sign.
    await tester.tap(find.text('Findings'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('View clinical sign').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('View clinical sign').first);
    await tester.pumpAndSettle();

    // ClinicalSignDetailPage is visible on top of ExaminationDetailPage.
    expect(find.text('HOW TO IDENTIFY IT'), findsOneWidget);
  });
}
