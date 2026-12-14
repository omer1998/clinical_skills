import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/database/converters/step_abnormality_list_converter.dart';
import 'package:clinical_examination/core/database/converters/string_list_converter.dart';
import 'package:drift/drift.dart';

// Educational content tables. Every row has a stable string id supplied by its
// per-system JSON bundle; bundle-level versioning is tracked in ContentBundles.

@DataClassName('ClinicalSystemRow')
class ClinicalSystems extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get summary => text()();
  TextColumn get iconKey => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ExaminationRow')
class Examinations extends Table {
  TextColumn get id => text()();
  TextColumn get systemId => text().references(ClinicalSystems, #id)();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get clinicalPurpose => text()();
  IntColumn get estimatedMinutes => integer()();
  TextColumn get difficulty => textEnum<Difficulty>()();
  BoolColumn get isFocused => boolean().withDefault(const Constant(false))();
  TextColumn get equipment => text()
      .map(const StringListConverter())
      .withDefault(const Constant('[]'))();
  TextColumn get completionSteps => text().map(const StringListConverter())();
  TextColumn get reviewStatus => textEnum<ReviewStatus>()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LearningObjectiveRow')
class LearningObjectives extends Table {
  TextColumn get id => text()();
  TextColumn get examinationId => text().references(Examinations, #id)();
  TextColumn get objective => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Hierarchical framework nodes. A null [parentSectionId] marks a major
/// section; otherwise the row is a subsection.
@DataClassName('ExaminationSectionRow')
class ExaminationSections extends Table {
  TextColumn get id => text()();
  TextColumn get examinationId => text().references(Examinations, #id)();
  TextColumn get parentSectionId => text().nullable()();
  TextColumn get title => text()();
  TextColumn get summary => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Individual examination steps. Section-level positioning is resolved onto
/// each step at import time so reads stay flat and fast.
@DataClassName('ExaminationStepRow')
class ExaminationSteps extends Table {
  TextColumn get id => text()();
  TextColumn get examinationId => text().references(Examinations, #id)();
  TextColumn get sectionId => text().references(ExaminationSections, #id)();
  IntColumn get sequenceIndex => integer()();
  TextColumn get title => text()();
  TextColumn get cue => text()();
  TextColumn get technique => text()();
  TextColumn get techniqueSteps => text()
      .map(const StringListConverter())
      .withDefault(const Constant('[]'))();
  TextColumn get patientPositioning => text().nullable()();
  TextColumn get examinerPositioning => text().nullable()();
  TextColumn get rationale => text().nullable()();
  TextColumn get normal => text().nullable()();
  TextColumn get abnormal => text().map(const StepAbnormalityListConverter())();
  TextColumn get mistakes => text().map(const StringListConverter())();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ClinicalSignRow')
class ClinicalSigns extends Table {
  TextColumn get id => text()();
  TextColumn get systemId => text().references(ClinicalSystems, #id)();
  TextColumn get name => text()();
  TextColumn get definition => text()();
  TextColumn get howToIdentify => text()();
  TextColumn get examinationTechnique => text()();
  TextColumn get normalVsAbnormal => text().nullable()();
  TextColumn get clinicalSignificance => text()();
  TextColumn get commonAssociations =>
      text().map(const StringListConverter())();
  TextColumn get reviewStatus => textEnum<ReviewStatus>()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ClinicalSignExaminationLinkRow')
class ClinicalSignExaminationLinks extends Table {
  TextColumn get signId => text().references(ClinicalSigns, #id)();
  TextColumn get examinationId => text().references(Examinations, #id)();

  @override
  Set<Column> get primaryKey => {signId, examinationId};
}

@DataClassName('MediaAssetRow')
class MediaAssets extends Table {
  TextColumn get id => text()();
  TextColumn get examinationId =>
      text().nullable().references(Examinations, #id)();
  TextColumn get stepId =>
      text().nullable().references(ExaminationSteps, #id)();
  TextColumn get signId => text().nullable().references(ClinicalSigns, #id)();
  TextColumn get type => textEnum<MediaType>()();
  TextColumn get title => text()();
  TextColumn get caption => text()();
  TextColumn get assetPath => text().nullable()();
  TextColumn get remoteUrl => text().nullable()();
  BoolColumn get isPlaceholder => boolean().withDefault(const Constant(true))();
  TextColumn get guideSteps => text()
      .map(const StringListConverter())
      .withDefault(const Constant('[]'))();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InterpretationFindingRow')
class InterpretationFindings extends Table {
  TextColumn get id => text()();
  TextColumn get examinationId => text().references(Examinations, #id)();
  TextColumn get finding => text()();
  TextColumn get category => textEnum<FindingCategory>()();
  TextColumn get significance => text()();
  TextColumn get linkedSignId => text().nullable()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Installed content bundles and their versions (sync bookkeeping).
@DataClassName('ContentBundleRow')
class ContentBundles extends Table {
  TextColumn get id => text()();
  IntColumn get version => integer()();
  DateTimeColumn get importedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
