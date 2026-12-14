import 'package:clinical_examination/core/errors/exceptions.dart';
import 'package:clinical_examination/core/errors/failure.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:flutter/foundation.dart';

/// Runs a local data operation and converts thrown errors into [Failed].
Future<Result<T>> guardLocal<T>(
  Future<T> Function() action, {
  Failure fallbackFailure = const DatabaseFailure(),
}) async {
  try {
    return Success(await action());
  } on NotFoundException catch (error) {
    return Failed(NotFoundFailure(error.message));
  } catch (error, stackTrace) {
    debugPrint('Local operation failed: $error\n$stackTrace');
    return Failed(fallbackFailure);
  }
}

/// Wraps a reactive local query so that errors surface as [Failed] values
/// instead of terminating listeners with exceptions.
Stream<Result<T>> guardLocalStream<T>(Stream<T> source) async* {
  try {
    await for (final value in source) {
      yield Success(value);
    }
  } catch (error, stackTrace) {
    debugPrint('Local stream failed: $error\n$stackTrace');
    yield const Failed(DatabaseFailure());
  }
}
