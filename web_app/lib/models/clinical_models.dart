/// Pure-Dart models matching the exact slim JSON schema in `assets/content/*.json`.
///
/// Notice: zero Flutter imports — these models run natively in Jaspr HTML/CSS.
library;

class ClinicalBundle {
  ClinicalBundle({
    required this.id,
    required this.version,
    required this.systems,
    required this.examinations,
    required this.clinicalSigns,
    this.updatedAt,
  });

  final String id;
  int version;
  DateTime? updatedAt;
  final List<ClinicalSystem> systems;
  final List<ClinicalExamination> examinations;
  final List<ClinicalSign> clinicalSigns;

  factory ClinicalBundle.fromJson(Map<String, dynamic> json) {
    final rawUpdated = json['updatedAt'] as String?;
    return ClinicalBundle(
      id: json['id'] as String,
      version: (json['version'] as num?)?.toInt() ?? 1,
      updatedAt: rawUpdated != null ? DateTime.tryParse(rawUpdated) : null,
      systems: ((json['systems'] as List?) ?? const [])
          .cast<Map<String, dynamic>>()
          .map(ClinicalSystem.fromJson)
          .toList(),
      examinations: ((json['examinations'] as List?) ?? const [])
          .cast<Map<String, dynamic>>()
          .map(ClinicalExamination.fromJson)
          .toList(),
      clinicalSigns: ((json['clinicalSigns'] as List?) ?? const [])
          .cast<Map<String, dynamic>>()
          .map(ClinicalSign.fromJson)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'version': version,
        'systems': systems.map((s) => s.toJson()).toList(),
        'examinations': examinations.map((e) => e.toJson()).toList(),
        if (clinicalSigns.isNotEmpty)
          'clinicalSigns': clinicalSigns.map((s) => s.toJson()).toList(),
      };
}

class ClinicalSystem {
  ClinicalSystem({
    required this.id,
    required this.name,
    required this.summary,
    required this.iconKey,
    required this.sortOrder,
  });

  final String id;
  String name;
  String summary;
  String iconKey;
  int sortOrder;

  factory ClinicalSystem.fromJson(Map<String, dynamic> json) => ClinicalSystem(
        id: json['id'] as String,
        name: json['name'] as String,
        summary: json['summary'] as String,
        iconKey: json['iconKey'] as String? ?? 'cardiovascular',
        sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'summary': summary,
        'iconKey': iconKey,
        'sortOrder': sortOrder,
      };
}

class ClinicalExamination {
  ClinicalExamination({
    required this.id,
    required this.systemId,
    required this.title,
    required this.description,
    required this.clinicalPurpose,
    required this.estimatedMinutes,
    required this.difficulty,
    required this.isFocused,
    required this.sortOrder,
    required this.reviewStatus,
    required this.equipment,
    required this.objectives,
    required this.sections,
    required this.interpretation,
    required this.completionSteps,
  });

  final String id;
  final String systemId;
  String title;
  String description;
  String clinicalPurpose;
  int estimatedMinutes;
  String difficulty;
  bool isFocused;
  int sortOrder;
  String reviewStatus;
  List<String> equipment;
  List<String> objectives;
  List<ExamSection> sections;
  List<ExamFinding> interpretation;
  List<String> completionSteps;

  /// Flattens all steps depth-first in exact examination sequence.
  List<ExamStep> get allSteps {
    final out = <ExamStep>[];
    void walk(ExamSection s, {String? patient, String? examiner}) {
      final p = s.patientPositioning ?? patient;
      final e = s.examinerPositioning ?? examiner;
      for (final step in s.steps) {
        out.add(step.withInherited(sectionTitle: s.title, patient: p, examiner: e));
      }
      for (final sub in s.subsections) {
        walk(sub, patient: p, examiner: e);
      }
    }

    for (final s in sections) {
      walk(s);
    }
    return out;
  }

  factory ClinicalExamination.fromJson(Map<String, dynamic> json) {
    return ClinicalExamination(
      id: json['id'] as String,
      systemId: json['systemId'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      clinicalPurpose: json['clinicalPurpose'] as String? ?? '',
      estimatedMinutes: (json['estimatedMinutes'] as num?)?.toInt() ?? 15,
      difficulty: json['difficulty'] as String? ?? 'intermediate',
      isFocused: json['isFocused'] as bool? ?? false,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      reviewStatus: json['reviewStatus'] as String? ?? 'pendingClinicalReview',
      equipment:
          ((json['equipment'] as List?) ?? const []).cast<String>().toList(),
      objectives: ((json['objectives'] as List?) ?? const [])
          .map((o) => o is Map ? (o['text'] as String) : o.toString())
          .toList(),
      sections: ((json['sections'] as List?) ?? const [])
          .cast<Map<String, dynamic>>()
          .map(ExamSection.fromJson)
          .toList(),
      interpretation: ((json['interpretation'] as List?) ?? const [])
          .cast<Map<String, dynamic>>()
          .map(ExamFinding.fromJson)
          .toList(),
      completionSteps: ((json['completionSteps'] as List?) ?? const [])
          .cast<String>()
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'systemId': systemId,
        'title': title,
        'description': description,
        'clinicalPurpose': clinicalPurpose,
        'estimatedMinutes': estimatedMinutes,
        'difficulty': difficulty,
        if (isFocused) 'isFocused': true,
        'sortOrder': sortOrder,
        'reviewStatus': reviewStatus,
        if (equipment.isNotEmpty) 'equipment': equipment,
        if (objectives.isNotEmpty)
          'objectives': [
            for (var i = 0; i < objectives.length; i++)
              {'id': '$id.obj.${i + 1}', 'text': objectives[i]},
          ],
        if (sections.isNotEmpty)
          'sections': sections.map((s) => s.toJson()).toList(),
        if (interpretation.isNotEmpty)
          'interpretation': interpretation.map((f) => f.toJson()).toList(),
        if (completionSteps.isNotEmpty) 'completionSteps': completionSteps,
      };
}

class ExamSection {
  ExamSection({
    required this.id,
    required this.title,
    required this.summary,
    this.patientPositioning,
    this.examinerPositioning,
    required this.steps,
    required this.subsections,
  });

  final String id;
  String title;
  String summary;
  String? patientPositioning;
  String? examinerPositioning;
  final List<ExamStep> steps;
  final List<ExamSection> subsections;

  factory ExamSection.fromJson(Map<String, dynamic> json) => ExamSection(
        id: json['id'] as String,
        title: json['title'] as String,
        summary: json['summary'] as String? ?? '',
        patientPositioning: json['patientPositioning'] as String?,
        examinerPositioning: json['examinerPositioning'] as String?,
        steps: ((json['steps'] as List?) ?? const [])
            .cast<Map<String, dynamic>>()
            .map(ExamStep.fromJson)
            .toList(),
        subsections: ((json['subsections'] as List?) ?? const [])
            .cast<Map<String, dynamic>>()
            .map(ExamSection.fromJson)
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'summary': summary,
        if (patientPositioning != null)
          'patientPositioning': patientPositioning,
        if (examinerPositioning != null)
          'examinerPositioning': examinerPositioning,
        if (steps.isNotEmpty) 'steps': steps.map((s) => s.toJson()).toList(),
        if (subsections.isNotEmpty)
          'subsections': subsections.map((s) => s.toJson()).toList(),
      };
}

class ExamStep {
  ExamStep({
    required this.id,
    required this.title,
    required this.cue,
    required this.technique,
    required this.techniqueSteps,
    this.sectionTitle = '',
    this.patientPositioning,
    this.examinerPositioning,
    this.rationale,
    this.normal,
    required this.abnormal,
    required this.mistakes,
    required this.media,
  });

  final String id;
  String title;
  String cue;
  String technique;
  List<String> techniqueSteps;
  String sectionTitle;
  String? patientPositioning;
  String? examinerPositioning;
  String? rationale;
  String? normal;
  List<StepAbnormality> abnormal;
  List<String> mistakes;
  List<ClinicalMedia> media;

  ExamStep withInherited({
    required String sectionTitle,
    String? patient,
    String? examiner,
  }) =>
      ExamStep(
        id: id,
        title: title,
        cue: cue,
        technique: technique,
        techniqueSteps: techniqueSteps,
        sectionTitle: sectionTitle,
        patientPositioning: patientPositioning ?? patient,
        examinerPositioning: examinerPositioning ?? examiner,
        rationale: rationale,
        normal: normal,
        abnormal: abnormal,
        mistakes: mistakes,
        media: media,
      );

  factory ExamStep.fromJson(Map<String, dynamic> json) => ExamStep(
        id: json['id'] as String,
        title: json['title'] as String,
        cue: json['cue'] as String? ?? '',
        technique: json['technique'] as String? ?? '',
        techniqueSteps: ((json['techniqueSteps'] as List?) ?? const [])
            .cast<String>()
            .toList(),
        patientPositioning: json['patientPositioning'] as String?,
        examinerPositioning: json['examinerPositioning'] as String?,
        rationale: json['rationale'] as String?,
        normal: json['normal'] as String?,
        abnormal: ((json['abnormal'] as List?) ?? const [])
            .map(StepAbnormality.fromDynamic)
            .toList(),
        mistakes:
            ((json['mistakes'] as List?) ?? const []).cast<String>().toList(),
        media: ((json['media'] as List?) ?? const [])
            .cast<Map<String, dynamic>>()
            .map(ClinicalMedia.fromJson)
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'cue': cue,
        'technique': technique,
        if (techniqueSteps.isNotEmpty) 'techniqueSteps': techniqueSteps,
        if (patientPositioning != null)
          'patientPositioning': patientPositioning,
        if (examinerPositioning != null)
          'examinerPositioning': examinerPositioning,
        if (rationale != null) 'rationale': rationale,
        if (normal != null) 'normal': normal,
        if (abnormal.isNotEmpty)
          'abnormal': abnormal.map((a) => a.toJson()).toList(),
        if (mistakes.isNotEmpty) 'mistakes': mistakes,
        if (media.isNotEmpty) 'media': media.map((m) => m.toJson()).toList(),
      };
}

class StepAbnormality {
  StepAbnormality({
    required this.title,
    this.features,
    this.significance,
    this.linkedSignId,
  });

  String title;
  String? features;
  String? significance;
  String? linkedSignId;

  bool get hasDetails =>
      features != null || significance != null || linkedSignId != null;

  factory StepAbnormality.fromDynamic(Object? raw) {
    if (raw is String) return StepAbnormality(title: raw);
    final map = raw as Map<String, dynamic>;
    return StepAbnormality(
      title: map['title'] as String,
      features: map['features'] as String?,
      significance: map['significance'] as String?,
      linkedSignId: map['linkedSignId'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        if (features != null) 'features': features,
        if (significance != null) 'significance': significance,
        if (linkedSignId != null) 'linkedSignId': linkedSignId,
      };
}

class ExamFinding {
  ExamFinding({
    required this.id,
    required this.finding,
    required this.category,
    required this.significance,
    this.linkedSignId,
  });

  final String id;
  String finding;
  String category;
  String significance;
  String? linkedSignId;

  factory ExamFinding.fromJson(Map<String, dynamic> json) => ExamFinding(
        id: json['id'] as String,
        finding: json['finding'] as String,
        category: json['category'] as String? ?? 'abnormal',
        significance: json['significance'] as String? ?? '',
        linkedSignId: json['linkedSignId'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'finding': finding,
        'category': category,
        'significance': significance,
        if (linkedSignId != null) 'linkedSignId': linkedSignId,
      };
}

class ClinicalMedia {
  ClinicalMedia({
    required this.id,
    required this.type,
    required this.title,
    required this.caption,
    this.assetPath,
    this.remoteUrl,
    this.isPlaceholder = true,
    List<String>? guideSteps,
  }) : guideSteps = guideSteps ?? [];

  final String id;
  String type;
  String title;
  String caption;
  String? assetPath;
  String? remoteUrl;
  bool isPlaceholder;
  List<String> guideSteps;

  factory ClinicalMedia.fromJson(Map<String, dynamic> json) => ClinicalMedia(
        id: json['id'] as String,
        type: json['type'] as String? ?? 'illustration',
        title: json['title'] as String? ?? '',
        caption: json['caption'] as String? ?? '',
        assetPath: json['assetPath'] as String?,
        remoteUrl: json['remoteUrl'] as String?,
        isPlaceholder: json['isPlaceholder'] as bool? ?? true,
        guideSteps:
            ((json['guideSteps'] as List?) ?? const []).cast<String>().toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'title': title,
        'caption': caption,
        if (assetPath != null) 'assetPath': assetPath,
        if (remoteUrl != null) 'remoteUrl': remoteUrl,
        if (!isPlaceholder) 'isPlaceholder': false,
        if (guideSteps.isNotEmpty) 'guideSteps': guideSteps,
      };
}

class ClinicalSign {
  ClinicalSign({
    required this.id,
    required this.systemId,
    required this.name,
    required this.definition,
    required this.howToIdentify,
    required this.examinationTechnique,
    this.normalVsAbnormal,
    required this.clinicalSignificance,
    required this.commonAssociations,
    required this.linkedExaminationIds,
    required this.media,
    required this.reviewStatus,
    required this.sortOrder,
  });

  final String id;
  final String systemId;
  String name;
  String definition;
  String howToIdentify;
  String examinationTechnique;
  String? normalVsAbnormal;
  String clinicalSignificance;
  List<String> commonAssociations;
  List<String> linkedExaminationIds;
  List<ClinicalMedia> media;
  String reviewStatus;
  int sortOrder;

  factory ClinicalSign.fromJson(Map<String, dynamic> json) => ClinicalSign(
        id: json['id'] as String,
        systemId: json['systemId'] as String? ?? 'cardiovascular',
        name: json['name'] as String,
        definition: json['definition'] as String? ?? '',
        howToIdentify: json['howToIdentify'] as String? ?? '',
        examinationTechnique: json['examinationTechnique'] as String? ?? '',
        normalVsAbnormal: json['normalVsAbnormal'] as String?,
        clinicalSignificance: json['clinicalSignificance'] as String? ?? '',
        commonAssociations: ((json['commonAssociations'] as List?) ?? const [])
            .cast<String>()
            .toList(),
        linkedExaminationIds:
            ((json['linkedExaminationIds'] as List?) ?? const [])
                .cast<String>()
                .toList(),
        media: ((json['media'] as List?) ?? const [])
            .cast<Map<String, dynamic>>()
            .map(ClinicalMedia.fromJson)
            .toList(),
        reviewStatus: json['reviewStatus'] as String? ?? 'pendingClinicalReview',
        sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'systemId': systemId,
        'name': name,
        'definition': definition,
        'howToIdentify': howToIdentify,
        'examinationTechnique': examinationTechnique,
        if (normalVsAbnormal != null) 'normalVsAbnormal': normalVsAbnormal,
        'clinicalSignificance': clinicalSignificance,
        if (commonAssociations.isNotEmpty)
          'commonAssociations': commonAssociations,
        if (linkedExaminationIds.isNotEmpty)
          'linkedExaminationIds': linkedExaminationIds,
        if (media.isNotEmpty) 'media': media.map((m) => m.toJson()).toList(),
        'reviewStatus': reviewStatus,
        'sortOrder': sortOrder,
      };
}
