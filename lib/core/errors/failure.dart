/// Domain-level description of something that went wrong.
///
/// Failures cross layer boundaries instead of raw exceptions so that the
/// presentation layer can render user-friendly messages.
sealed class Failure {
  const Failure(this.message);

  final String message;
}

final class DatabaseFailure extends Failure {
  const DatabaseFailure([super.message = 'Local data could not be read.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([
    super.message = 'The requested content could not be found.',
  ]);
}

final class ContentFailure extends Failure {
  const ContentFailure([
    super.message = 'Educational content could not be loaded.',
  ]);
}

final class AuthFailure extends Failure {
  const AuthFailure(super.message);
}
