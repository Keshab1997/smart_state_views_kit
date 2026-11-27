import 'package:flutter/material.dart';

import 'async_view_state.dart';
import 'skeleton_shimmer.dart';
import 'state_view_strings.dart';

/// Polished Material 3 empty state card with icon badge and optional actions.
class SmartEmptyStateView extends StatelessWidget {
  const SmartEmptyStateView({
    super.key,
    this.icon = Icons.inbox_outlined,
    this.title,
    this.subtitle,
    this.actionLabel,
    this.actionIcon = Icons.add_rounded,
    this.onAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.strings = const StateViewStrings.en(),
    this.padding = const EdgeInsets.all(24),
  });

  /// Preset for filtered/searched lists with 1-tap filter clear button.
  factory SmartEmptyStateView.noSearchResults({
    Key? key,
    required VoidCallback onClearFilters,
    StateViewStrings strings = const StateViewStrings.en(),
    String? title,
    String? subtitle,
  }) {
    return SmartEmptyStateView(
      key: key,
      icon: Icons.search_off_rounded,
      title: title ?? strings.noSearchResultsTitle,
      subtitle: subtitle ?? strings.noSearchResultsSubtitle,
      actionLabel: strings.clearSearchLabel,
      actionIcon: Icons.filter_alt_off_rounded,
      onAction: onClearFilters,
      strings: strings,
    );
  }

  final IconData icon;
  final String? title;
  final String? subtitle;
  final String? actionLabel;
  final IconData actionIcon;
  final VoidCallback? onAction;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;
  final StateViewStrings strings;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: padding,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 34,
                  color: scheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                title ?? strings.emptyTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle ?? strings.emptySubtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              if (actionLabel != null && onAction != null) ...<Widget>[
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: onAction,
                  icon: Icon(actionIcon, size: 18),
                  label: Text(actionLabel!),
                ),
              ],
              if (secondaryActionLabel != null &&
                  onSecondaryAction != null) ...<Widget>[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: onSecondaryAction,
                  child: Text(secondaryActionLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Friendly offline/server error view with 1-tap Retry and optional details.
class SmartErrorRetryView extends StatefulWidget {
  const SmartErrorRetryView({
    super.key,
    required this.onRetry,
    this.title,
    this.message,
    this.isOffline = false,
    this.technicalDetails,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.strings = const StateViewStrings.en(),
    this.padding = const EdgeInsets.all(24),
  });

  final VoidCallback onRetry;
  final String? title;
  final String? message;
  final bool isOffline;
  final String? technicalDetails;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;
  final StateViewStrings strings;
  final EdgeInsetsGeometry padding;

  @override
  State<SmartErrorRetryView> createState() => _SmartErrorRetryViewState();
}

class _SmartErrorRetryViewState extends State<SmartErrorRetryView> {
  bool _detailsExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final strings = widget.strings;
    final effectiveTitle = widget.title ??
        (widget.isOffline ? strings.offlineTitle : strings.errorTitle);
    final effectiveMessage = widget.message ??
        (widget.isOffline ? strings.offlineSubtitle : strings.errorSubtitle);
    final iconData =
        widget.isOffline ? Icons.wifi_off_rounded : Icons.error_outline_rounded;

    return Center(
      child: SingleChildScrollView(
        padding: widget.padding,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: scheme.errorContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  iconData,
                  size: 34,
                  color: scheme.onErrorContainer,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                effectiveTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                effectiveMessage,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: widget.onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(strings.retryLabel),
              ),
              if (widget.secondaryActionLabel != null &&
                  widget.onSecondaryAction != null) ...<Widget>[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: widget.onSecondaryAction,
                  child: Text(widget.secondaryActionLabel!),
                ),
              ],
              if (widget.technicalDetails != null &&
                  widget.technicalDetails!.trim().isNotEmpty) ...<Widget>[
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: () {
                    setState(() => _detailsExpanded = !_detailsExpanded);
                  },
                  icon: Icon(
                    _detailsExpanded
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    size: 18,
                  ),
                  label: Text(
                    _detailsExpanded
                        ? strings.hideDetailsLabel
                        : strings.showDetailsLabel,
                  ),
                ),
                if (_detailsExpanded)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: SelectableText(
                      widget.technicalDetails!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Declarative widget switcher for [SmartAsyncState].
class SmartAsyncStateView<T> extends StatelessWidget {
  const SmartAsyncStateView({
    super.key,
    required this.state,
    required this.dataBuilder,
    required this.onRetry,
    this.strings = const StateViewStrings.en(),
    this.loadingBuilder,
    this.emptyBuilder,
    this.errorBuilder,
    this.skeletonItemCount = 5,
    this.emptyIcon = Icons.inbox_outlined,
    this.emptyTitle,
    this.emptySubtitle,
    this.emptyActionLabel,
    this.onEmptyAction,
    this.showTechnicalErrorDetails = false,
  });

  final SmartAsyncState<T> state;
  final Widget Function(BuildContext context, T data) dataBuilder;
  final VoidCallback onRetry;
  final StateViewStrings strings;
  final WidgetBuilder? loadingBuilder;
  final WidgetBuilder? emptyBuilder;
  final Widget Function(BuildContext context, SmartAsyncState<T> state)?
      errorBuilder;
  final int skeletonItemCount;
  final IconData emptyIcon;
  final String? emptyTitle;
  final String? emptySubtitle;
  final String? emptyActionLabel;
  final VoidCallback? onEmptyAction;
  final bool showTechnicalErrorDetails;

  @override
  Widget build(BuildContext context) {
    switch (state.status) {
      case SmartAsyncStatus.initial:
      case SmartAsyncStatus.loading:
        if (loadingBuilder != null) {
          return loadingBuilder!(context);
        }
        return SmartSkeletonList(
          itemCount: skeletonItemCount,
          strings: strings,
        );
      case SmartAsyncStatus.empty:
        if (emptyBuilder != null) {
          return emptyBuilder!(context);
        }
        return SmartEmptyStateView(
          icon: emptyIcon,
          title: emptyTitle,
          subtitle: emptySubtitle,
          actionLabel: emptyActionLabel,
          onAction: onEmptyAction,
          strings: strings,
        );
      case SmartAsyncStatus.error:
        if (errorBuilder != null) {
          return errorBuilder!(context, state);
        }
        return SmartErrorRetryView(
          onRetry: onRetry,
          message: state.errorMessage,
          isOffline: state.isOffline,
          technicalDetails:
              showTechnicalErrorDetails ? state.error?.toString() : null,
          strings: strings,
        );
      case SmartAsyncStatus.data:
        return dataBuilder(context, state.value as T);
    }
  }
}
