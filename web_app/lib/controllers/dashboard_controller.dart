import '../components/editors/editor_helpers.dart';
import '../models/clinical_models.dart';
import '../models/media_collector.dart';
import '../services/browser_file_service.dart';
import '../services/supabase_staff_service.dart';

enum DashboardTab { exams, signs, system, json }

class StatusBanner {
  const StatusBanner({required this.message, this.isError = false});

  final String message;
  final bool isError;
}

/// Resolved position of an `ExamStep` within an examination's hierarchy,
/// including inherited positioning and section trail for breadcrumbs.
class StepLocation {
  const StepLocation({
    required this.step,
    required this.sectionPath,
    required this.flatIndex,
    required this.totalSteps,
    this.inheritedPatientPositioning,
    this.inheritedExaminerPositioning,
  });

  final ExamStep step;
  final List<ExamSection> sectionPath;
  final int flatIndex;
  final int totalSteps;
  final String? inheritedPatientPositioning;
  final String? inheritedExaminerPositioning;

  String get sectionTitle => sectionPath.isEmpty ? '' : sectionPath.last.title;
}

/// Owns all Staff Dashboard state, hierarchy navigation, and bundle mutations,
/// keeping UI components purely focused on rendering and user interaction.
class DashboardController {
  DashboardController({SupabaseStaffService? service}) : _service = service ?? SupabaseStaffService.instance;

  final SupabaseStaffService _service;
  final Set<String> _dirtyBundleIds = {};
  final List<void Function()> _listeners = [];

  String? selectedSystemId;
  String? selectedExamId;
  String? selectedSectionId;
  String? selectedStepId;
  DashboardTab activeTab = DashboardTab.exams;
  StatusBanner? status;
  bool isPublishing = false;
  bool isReloading = false;

  List<ClinicalBundle> get bundles => _service.bundles;
  bool get isConnectedToSupabase => _service.isConnectedToSupabase;

  ClinicalBundle? get activeBundle {
    if (bundles.isEmpty) return null;
    return bundles.firstWhere(
      (bundle) => bundle.systems.any((sys) => sys.id == selectedSystemId),
      orElse: () => bundles.first,
    );
  }

  String? get activeSystemId => activeBundle?.systems.firstOrNull?.id;

  ClinicalExamination? get activeExam {
    final bundle = activeBundle;
    final examId = selectedExamId;
    if (bundle == null || examId == null) return null;
    return bundle.examinations.where((exam) => exam.id == examId).firstOrNull;
  }

  /// Resolves the currently selected step (if any) with its full section trail
  /// and flat index for Previous / Next step navigation.
  StepLocation? get activeStepLocation {
    final exam = activeExam;
    final stepId = selectedStepId;
    if (exam == null || stepId == null) return null;
    final locations = _flattenStepLocations(exam);
    return locations.where((loc) => loc.step.id == stepId).firstOrNull;
  }

  bool isBundleDirty(String bundleId) => _dirtyBundleIds.contains(bundleId);

  void addListener(void Function() listener) {
    _listeners.add(listener);
    _service.addListener(listener);
  }

  void removeListener(void Function() listener) {
    _listeners.remove(listener);
    _service.removeListener(listener);
  }

  void _notify() {
    for (final listener in [..._listeners]) {
      listener();
    }
  }

  // ---------------------------------------------------------------------------
  // Hierarchy navigation (auto-scrolls to top on every transition)
  // ---------------------------------------------------------------------------

  void selectSystem(String systemId) {
    selectedSystemId = systemId;
    selectedExamId = null;
    selectedSectionId = null;
    selectedStepId = null;
    BrowserFileService.scrollToTop();
    _notify();
  }

  void selectTab(DashboardTab tab) {
    activeTab = tab;
    if (tab != DashboardTab.exams) {
      selectedStepId = null;
      selectedSectionId = null;
    }
    BrowserFileService.scrollToTop();
    _notify();
  }

  void selectExam(String? examId, {String? systemId}) {
    if (systemId != null) selectedSystemId = systemId;
    activeTab = DashboardTab.exams;
    selectedExamId = examId;
    selectedSectionId = null;
    selectedStepId = null;
    BrowserFileService.scrollToTop();
    _notify();
  }

  void selectSection({
    required String systemId,
    required String examId,
    required String sectionId,
  }) {
    selectedSystemId = systemId;
    activeTab = DashboardTab.exams;
    selectedExamId = examId;
    selectedSectionId = sectionId;
    selectedStepId = null;
    BrowserFileService.scrollToTop();
    _notify();
  }

  void selectStep({
    required String systemId,
    required String examId,
    required String stepId,
  }) {
    selectedSystemId = systemId;
    activeTab = DashboardTab.exams;
    selectedExamId = examId;
    selectedStepId = stepId;
    final loc = activeStepLocation;
    selectedSectionId = loc?.sectionPath.lastOrNull?.id;
    BrowserFileService.scrollToTop();
    _notify();
  }

  /// Navigates one level up in the hierarchy: Step -> Exam Framework -> Exams list.
  void navigateBack() {
    if (selectedStepId != null) {
      selectedStepId = null;
    } else if (selectedExamId != null) {
      selectedExamId = null;
      selectedSectionId = null;
    }
    BrowserFileService.scrollToTop();
    _notify();
  }

  /// Moves to the previous (-1) or next (+1) step in the current examination.
  void selectAdjacentStep(int delta) {
    final exam = activeExam;
    final current = activeStepLocation;
    if (exam == null || current == null) return;
    final locations = _flattenStepLocations(exam);
    final nextIndex = current.flatIndex + delta;
    if (nextIndex < 0 || nextIndex >= locations.length) return;
    final target = locations[nextIndex];
    selectedStepId = target.step.id;
    selectedSectionId = target.sectionPath.lastOrNull?.id;
    BrowserFileService.scrollToTop();
    _notify();
  }

  List<StepLocation> _flattenStepLocations(ClinicalExamination exam) {
    final collected =
        <
          ({
            ExamStep step,
            List<ExamSection> path,
            String? patient,
            String? examiner,
          })
        >[];

    void walk(
      ExamSection sec,
      List<ExamSection> ancestors,
      String? parentPatient,
      String? parentExaminer,
    ) {
      final path = [...ancestors, sec];
      final effPatient = sec.patientPositioning ?? parentPatient;
      final effExaminer = sec.examinerPositioning ?? parentExaminer;
      for (final step in sec.steps) {
        collected.add((
          step: step,
          path: path,
          patient: effPatient,
          examiner: effExaminer,
        ));
      }
      for (final sub in sec.subsections) {
        walk(sub, path, effPatient, effExaminer);
      }
    }

    for (final sec in exam.sections) {
      walk(sec, const [], null, null);
    }

    return [
      for (final (idx, item) in collected.indexed)
        StepLocation(
          step: item.step,
          sectionPath: item.path,
          flatIndex: idx,
          totalSteps: collected.length,
          inheritedPatientPositioning: item.patient,
          inheritedExaminerPositioning: item.examiner,
        ),
    ];
  }

  // ---------------------------------------------------------------------------
  // Status & bundle mutations
  // ---------------------------------------------------------------------------

  void setStatus(String message, {bool isError = false}) {
    status = StatusBanner(message: message, isError: isError);
    _notify();
  }

  void markDirty(ClinicalBundle bundle) {
    _dirtyBundleIds.add(bundle.id);
    _service.notify();
  }

  void createSystem(String rawName) {
    final name = rawName.trim();
    final slug = slugify(name);
    if (name.isEmpty || slug.isEmpty) return;

    final duplicate = bundles.any(
      (bundle) => bundle.systems.any((sys) => sys.id == slug),
    );
    if (duplicate) {
      setStatus('A system with ID "$slug" already exists.', isError: true);
      return;
    }

    final bundle = ClinicalBundle(
      id: 'bundle.$slug',
      version: 1,
      systems: [
        ClinicalSystem(
          id: slug,
          name: name,
          summary: 'Clinical examinations for $name.',
          iconKey: 'cardiovascular',
          sortOrder: bundles.length,
        ),
      ],
      examinations: [],
      clinicalSigns: [],
    );

    bundles.add(bundle);
    _dirtyBundleIds.add(bundle.id);
    selectedSystemId = slug;
    selectedExamId = null;
    selectedSectionId = null;
    selectedStepId = null;
    activeTab = DashboardTab.system;
    status = null;
    BrowserFileService.scrollToTop();
    _service.notify();
  }

  Future<void> deleteSystem(ClinicalBundle bundle) async {
    final error = await _service.deleteBundle(bundle);
    if (error != null) {
      setStatus(error, isError: true);
      return;
    }
    _dirtyBundleIds.remove(bundle.id);
    selectedSystemId = null;
    selectedExamId = null;
    selectedSectionId = null;
    selectedStepId = null;
    setStatus('Deleted ${bundle.id}.');
  }

  void addExamination(ClinicalBundle bundle, String rawTitle) {
    final title = rawTitle.trim();
    final systemId = bundle.systems.firstOrNull?.id;
    if (title.isEmpty || systemId == null) return;

    final slug = slugify(title);
    final suffix = slug.isEmpty ? '${DateTime.now().millisecondsSinceEpoch}' : slug;
    final exam = ClinicalExamination(
      id: '${systemId}_$suffix',
      systemId: systemId,
      title: title,
      description: '',
      clinicalPurpose: '',
      estimatedMinutes: 15,
      difficulty: 'intermediate',
      isFocused: false,
      sortOrder: bundle.examinations.length,
      reviewStatus: 'pendingClinicalReview',
      equipment: [],
      objectives: [],
      sections: [],
      interpretation: [],
      completionSteps: [],
    );

    bundle.examinations.add(exam);
    selectedExamId = exam.id;
    selectedSectionId = null;
    selectedStepId = null;
    BrowserFileService.scrollToTop();
    markDirty(bundle);
  }

  Future<void> deleteExamination(
    ClinicalBundle bundle,
    ClinicalExamination exam,
  ) async {
    final media = MediaCollector.fromExamination(exam);
    final error = await _service.deleteMediaItems(media);
    if (error != null) {
      setStatus(error, isError: true);
      return;
    }

    bundle.examinations.remove(exam);
    _syncExamSortOrders(bundle);
    if (selectedExamId == exam.id) {
      selectedExamId = null;
      selectedSectionId = null;
      selectedStepId = null;
    }
    setStatus('Deleted examination "${exam.title}" and its uploaded media.');
    markDirty(bundle);
  }

  void reorderExamination(ClinicalBundle bundle, int from, int to) {
    moveListItem(bundle.examinations, from, to);
    _syncExamSortOrders(bundle);
    markDirty(bundle);
  }

  Future<void> publishBundle(ClinicalBundle bundle) async {
    isPublishing = true;
    status = null;
    _notify();

    final error = await _service.publishBundle(bundle);
    isPublishing = false;

    if (error != null) {
      setStatus(error, isError: true);
      return;
    }

    _dirtyBundleIds.remove(bundle.id);
    setStatus(
      isConnectedToSupabase
          ? 'Published ${bundle.id} v${bundle.version} to Supabase.'
          : 'Saved ${bundle.id} v${bundle.version} locally (export from JSON tab).',
    );
  }

  Future<void> reloadBundles() async {
    isReloading = true;
    status = null;
    _notify();

    await _service.loadBundles();
    isReloading = false;
    _dirtyBundleIds.clear();
    selectedExamId = null;
    selectedSectionId = null;
    selectedStepId = null;
    setStatus(
      'Reloaded bundles from ${isConnectedToSupabase ? 'Supabase' : 'local JSON'}.',
    );
  }

  void _syncExamSortOrders(ClinicalBundle bundle) {
    for (final (idx, exam) in bundle.examinations.indexed) {
      exam.sortOrder = idx;
    }
  }
}
