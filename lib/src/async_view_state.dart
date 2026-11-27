import 'package:flutter/foundation.dart';

/// Lifecycle phase of an asynchronous screen or section.
enum SmartAsyncStatus {
  initial,
  loading,
  empty,
  error,
  data,
}

/// Pure-Dart immutable state container decoupled from widgets.
@immutable
class SmartAsyncState<T> {
  const SmartAsyncState._({
    required this.status,
    this.value,
    this.error,
    this.errorMessage,
    this.isOffline = false,
  });

  const SmartAsyncState.initial() : this._(status: SmartAsyncStatus.initial);

  const SmartAsyncState.loading({T? previousValue})
      : this._(status: SmartAsyncStatus.loading, value: previousValue);

  const SmartAsyncState.empty() : this._(status: SmartAsyncStatus.empty);

  factory SmartAsyncState.error(
    Object error, {
    String? message,
    bool? isOffline,
    T? previousValue,
  }) {
    final detectedOffline = isOffline ?? looksLikeOfflineError(error);
    return SmartAsyncState._(
      status: SmartAsyncStatus.error,
      value: previousValue,
      error: error,
      errorMessage: message,
      isOffline: detectedOffline,
    );
  }

  const SmartAsyncState.data(T value)
      : this._(status: SmartAsyncStatus.data, value: value);

  /// Automatically returns [SmartAsyncState.empty] when [items] is empty,
  /// or [SmartAsyncState.data] when populated.
  static SmartAsyncState<List<E>> fromList<E>(List<E> items) {
    if (items.isEmpty) {
      return SmartAsyncState<List<E>>.empty();
    }
    return SmartAsyncState<List<E>>.data(List<E>.unmodifiable(items));
  }

  /// Heuristic detector for common Dart/Flutter network connectivity errors.
  static bool looksLikeOfflineError(Object? error) {
    if (error == null) return false;
    final lower = error.toString().toLowerCase();
    return lower.contains('socketexception') ||
        lower.contains('failed host lookup') ||
        lower.contains('network is unreachable') ||
        lower.contains('connection refused') ||
        lower.contains('clientexception') ||
        lower.contains('offline') ||
        lower.contains('timed out');
  }

  final SmartAsyncStatus status;
  final T? value;
  final Object? error;
  final String? errorMessage;
  final bool isOffline;

  bool get isInitial => status == SmartAsyncStatus.initial;
  bool get isLoading => status == SmartAsyncStatus.loading;
  bool get isEmpty => status == SmartAsyncStatus.empty;
  bool get hasError => status == SmartAsyncStatus.error;
  bool get hasData => status == SmartAsyncStatus.data && value != null;
}
