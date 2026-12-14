import 'package:clinical_examination/core/errors/result.dart';

/// Shared UI state for any screen that loads a single piece of data.
///
/// Every page renders the same four states (loading, empty, failure, loaded)
/// through `ViewStateView`, which keeps behaviour consistent across features.
sealed class ViewState<T> {
  const ViewState();
}

final class ViewLoading<T> extends ViewState<T> {
  const ViewLoading();
}

final class ViewEmpty<T> extends ViewState<T> {
  const ViewEmpty();
}

final class ViewFailure<T> extends ViewState<T> {
  const ViewFailure(this.message);

  final String message;
}

final class ViewLoaded<T> extends ViewState<T> {
  const ViewLoaded(this.data);

  final T data;
}

extension ResultToViewState<T> on Result<T> {
  /// Maps a [Result] to a [ViewState], treating data matched by [isEmpty] as
  /// the empty state.
  ViewState<T> toViewState({bool Function(T data)? isEmpty}) {
    return fold(
      onSuccess: (data) => (isEmpty?.call(data) ?? false)
          ? ViewEmpty<T>()
          : ViewLoaded<T>(data),
      onFailure: (failure) => ViewFailure<T>(failure.message),
    );
  }
}
