/// Enumerations shared by the content pipeline, the database and the domain
/// layer of several features. Their `name` values are the wire format used in
/// content bundles and in the database.
library;

enum Difficulty {
  foundation('Foundation'),
  intermediate('Intermediate'),
  advanced('Advanced');

  const Difficulty(this.label);

  final String label;
}

/// Editorial state of a piece of educational content.
enum ReviewStatus {
  draft('Draft'),
  pendingClinicalReview('Pending clinical review'),
  approved('Approved');

  const ReviewStatus(this.label);

  final String label;

  bool get requiresReviewNotice => this != ReviewStatus.approved;
}

enum MediaType {
  illustration('Illustration'),
  video('Demonstration video'),
  interactiveGuide('Interactive guide');

  const MediaType(this.label);

  final String label;
}

enum FindingCategory {
  normal('Normal'),
  abnormal('Abnormal');

  const FindingCategory(this.label);

  final String label;
}
