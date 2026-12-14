/// Thrown by data sources when a requested record does not exist.
///
/// Repositories translate it into a `NotFoundFailure`.
class NotFoundException implements Exception {
  const NotFoundException(this.message);

  final String message;

  @override
  String toString() => 'NotFoundException: $message';
}
