import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/widgets/state_views.dart';
import 'package:flutter/material.dart';

/// Renders the four [ViewState] variants consistently across the app.
class ViewStateView<T> extends StatelessWidget {
  const ViewStateView({
    super.key,
    required this.state,
    required this.builder,
    this.onRetry,
    this.emptyTitle = 'Nothing here yet',
    this.emptyMessage = 'Content will appear here once it is available.',
    this.emptyIcon = Icons.inbox_outlined,
  });

  final ViewState<T> state;
  final Widget Function(BuildContext context, T data) builder;
  final VoidCallback? onRetry;
  final String emptyTitle;
  final String emptyMessage;
  final IconData emptyIcon;

  @override
  Widget build(BuildContext context) {
    return switch (state) {
      ViewLoading<T>() => const LoadingView(),
      ViewEmpty<T>() => EmptyView(
          icon: emptyIcon,
          title: emptyTitle,
          message: emptyMessage,
        ),
      ViewFailure<T>(:final message) => ErrorView(
          message: message,
          onRetry: onRetry,
        ),
      ViewLoaded<T>(:final data) => builder(context, data),
    };
  }
}
