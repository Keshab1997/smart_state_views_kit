# `smart_state_views_kit`

Zero-plugin Material 3 async state views for Flutter apps (`EN` + `বাংলা`):

- **`SmartAsyncState<T>`**: Decoupled immutable state model (`loading`, `empty`, `error`, `data`) with `SmartAsyncState.fromList(...)` auto-empty detection and offline network heuristics.
- **`SmartSkeletonList` & `SmartSkeletonBone`**: Smooth shimmer placeholder cards driven by `Theme.of(context).colorScheme` (automatically test-safe so `pumpAndSettle` never hangs in consumer widget tests).
- **`SmartEmptyStateView`**: `.noItems(...)` & `.noSearchResults(...)` presets with primary CTA and 1-tap clear-filter button.
- **`SmartErrorRetryView`**: Friendly offline vs server error copy with 1-tap `Retry` (`আবার চেষ্টা করুন`) action and expandable technical details.
- **`SmartAsyncStateView<T>`**: Single declarative widget switching cleanly across loading, empty, error, and data states.
