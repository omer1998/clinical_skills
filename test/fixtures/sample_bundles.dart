import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/content/models/content_bundle_dto.dart';
import 'package:clinical_examination/core/content/models/step_abnormality.dart';
import 'package:clinical_examination/core/content/supabase_content_bundle_source.dart';

/// In-memory [RemoteContentBundleSource] used by unit and widget tests.
class FakeRemoteBundleSource implements RemoteContentBundleSource {
  FakeRemoteBundleSource(this.bundles);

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

/// Self-contained clinical bundles for offline tests (no `assets/content/` needed).
List<ContentBundleDto> buildSampleBundles() {
  return [
    const ContentBundleDto(
      id: 'bundle.cardiovascular',
      version: 8,
      systems: [
        ClinicalSystemDto(
          id: 'cardiovascular',
          name: 'Cardiovascular',
          summary: 'Pulses, JVP, precordium and heart sounds.',
          iconKey: 'cardiovascular',
          sortOrder: 0,
        ),
      ],
      examinations: [
        ExaminationDto(
          id: 'cvs_general',
          systemId: 'cardiovascular',
          title: 'General cardiovascular examination',
          description: 'Structured head-to-toe cardiovascular examination.',
          clinicalPurpose: 'Detect valve disease, arrhythmia and heart failure.',
          estimatedMinutes: 35,
          difficulty: Difficulty.intermediate,
          sortOrder: 0,
          equipment: ['Stethoscope', 'Pen torch'],
          objectives: [
            LearningObjectiveDto(
              id: 'cvs_general.obj.1',
              text: 'Perform a systematic cardiovascular examination.',
            ),
          ],
          sections: [
            ExaminationSectionDto(
              id: 'cvs_general.prep',
              title: 'Preparation',
              summary: 'Safe and respectful setup.',
              patientPositioning: 'Reclining at 45 degrees.',
              examinerPositioning: 'Standing at the patient right side.',
              steps: [
                ExaminationStepDto(
                  id: 'cvs_general.prep.introduction',
                  title: 'Hand hygiene and introduction',
                  cue: 'Wash hands, introduce yourself, confirm identity.',
                  technique: 'Use alcohol gel and greet the patient.',
                  rationale: 'Prevents cross-infection and builds trust.',
                  normal: 'Patient confirms identity comfortably.',
                ),
                ExaminationStepDto(
                  id: 'cvs_general.prep.consent',
                  title: 'Explanation and consent',
                  cue: 'Explain the exam and gain consent.',
                  technique: 'Explain clearly without jargon and offer chaperone.',
                  abnormal: [
                    StepAbnormality(
                      title: 'Raised JVP',
                      linkedSignId: 'sign.raised_jvp',
                    ),
                  ],
                ),
              ],
            ),
          ],
          interpretation: [
            InterpretationFindingDto(
              id: 'cvs_general.find.1',
              finding: 'Raised JVP (> 4 cm)',
              category: FindingCategory.abnormal,
              significance: 'Indicates elevated right atrial pressure.',
              linkedSignId: 'sign.raised_jvp',
            ),
          ],
          completionSteps: ['Thank the patient and wash hands.'],
        ),
        ExaminationDto(
          id: 'cvs_jvp',
          systemId: 'cardiovascular',
          title: 'JVP assessment',
          description: 'Focused jugular venous pressure assessment.',
          clinicalPurpose: 'Estimate right atrial pressure at the bedside.',
          estimatedMinutes: 10,
          difficulty: Difficulty.intermediate,
          isFocused: true,
          sortOrder: 1,
        ),
      ],
      clinicalSigns: [
        ClinicalSignDto(
          id: 'sign.raised_jvp',
          systemId: 'cardiovascular',
          name: 'Raised jugular venous pressure',
          definition: 'Internal jugular venous column > 4 cm above sternal angle.',
          howToIdentify: 'Inspect between the heads of sternocleidomastoid at 45°.',
          examinationTechnique: 'Use tangential light and measure vertical height.',
          clinicalSignificance: 'Right ventricular failure or fluid overload.',
          commonAssociations: ['Right heart failure', 'Fluid overload'],
          linkedExaminationIds: ['cvs_general', 'cvs_jvp'],
          sortOrder: 0,
        ),
        ClinicalSignDto(
          id: 'sign.clubbing',
          systemId: 'cardiovascular',
          name: 'Finger clubbing',
          definition: 'Loss of normal nail-fold angle.',
          howToIdentify: 'Check Schamroth window test.',
          examinationTechnique: 'Place opposing nails together.',
          clinicalSignificance: 'Infective endocarditis, cyanotic heart disease.',
          linkedExaminationIds: ['cvs_general'],
          sortOrder: 1,
        ),
      ],
    ),
    const ContentBundleDto(
      id: 'bundle.musculoskeletal',
      version: 1,
      systems: [
        ClinicalSystemDto(
          id: 'musculoskeletal',
          name: 'Musculoskeletal',
          summary: 'Joint inspection, palpation and movement.',
          iconKey: 'musculoskeletal',
          sortOrder: 1,
        ),
      ],
      examinations: [
        ExaminationDto(
          id: 'msk_knee',
          systemId: 'musculoskeletal',
          title: 'Knee examination',
          description: 'Look, feel, move and special tests for the knee.',
          clinicalPurpose: 'Assess effusion, stability and meniscal injury.',
          estimatedMinutes: 15,
          difficulty: Difficulty.foundation,
          isFocused: true,
          sortOrder: 0,
        ),
      ],
    ),
  ];
}
