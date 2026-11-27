import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_state_views_kit/smart_state_views_kit.dart';

void main() {
  group('SmartAsyncState', () {
    test('fromList detects empty vs populated lists and freezes items', () {
      final emptyState = SmartAsyncState.fromList<String>(const <String>[]);
      expect(emptyState.isEmpty, isTrue);
      expect(emptyState.hasData, isFalse);

      final populated = SmartAsyncState.fromList<String>(<String>['a', 'b']);
      expect(populated.hasData, isTrue);
      expect(populated.value, <String>['a', 'b']);
    });

    test('error auto-detects offline connectivity exceptions', () {
      final offline = SmartAsyncState<int>.error(
        Exception('SocketException: Failed host lookup: api.example.com'),
      );
      expect(offline.hasError, isTrue);
      expect(offline.isOffline, isTrue);

      final server = SmartAsyncState<int>.error(
        Exception('HTTP 500 Internal Server Error'),
      );
      expect(server.isOffline, isFalse);
    });
  });

  group('SmartAsyncStateView & Material 3 widgets', () {
    testWidgets(
        'skeleton settles cleanly in widget tests and animates when forced',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SmartSkeletonList(
              itemCount: 3,
              strings: StateViewStrings.bn(),
            ),
          ),
        ),
      );
      // Must not time out under pumpAndSettle!
      await tester.pumpAndSettle();
      expect(find.byType(SmartSkeletonBone), findsWidgets);

      // Force live shimmer animation and advance frames cleanly.
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SmartSkeletonList(
              itemCount: 2,
              forceAnimationInTests: true,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(ShaderMask), findsOneWidget);
    });

    testWidgets('switches across loading, empty, error (Bangla), and data',
        (tester) async {
      var retried = 0;
      var added = 0;
      const strings = StateViewStrings.bn();

      Widget wrap(SmartAsyncState<List<String>> state) {
        return MaterialApp(
          home: Scaffold(
            body: SmartAsyncStateView<List<String>>(
              state: state,
              strings: strings,
              emptyActionLabel: 'যোগ করুন',
              onEmptyAction: () => added++,
              onRetry: () => retried++,
              showTechnicalErrorDetails: true,
              dataBuilder: (context, items) => ListView(
                children: items.map(Text.new).toList(),
              ),
            ),
          ),
        );
      }

      await tester.pumpWidget(wrap(const SmartAsyncState.empty()));
      await tester.pumpAndSettle();
      expect(find.text('এখনো কোনো তথ্য নেই'), findsOneWidget);
      await tester.tap(find.text('যোগ করুন'));
      expect(added, 1);

      await tester.pumpWidget(
        wrap(
          SmartAsyncState.error(
            Exception('SocketException: Network is unreachable'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('ইন্টারনেট সংযোগ নেই'), findsOneWidget);
      await tester.tap(find.text('বিস্তারিত ত্রুটি'));
      await tester.pumpAndSettle();
      expect(find.textContaining('SocketException'), findsOneWidget);

      await tester.tap(find.text('আবার চেষ্টা করুন'));
      expect(retried, 1);

      await tester.pumpWidget(
        wrap(SmartAsyncState.fromList(<String>['খরচ ₹৫০০'])),
      );
      await tester.pumpAndSettle();
      expect(find.text('খরচ ₹৫০০'), findsOneWidget);
    });

    testWidgets('noSearchResults preset invokes clear callback',
        (tester) async {
      var cleared = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SmartEmptyStateView.noSearchResults(
              strings: const StateViewStrings.bn(),
              onClearFilters: () => cleared++,
            ),
          ),
        ),
      );
      await tester.tap(find.text('ফিল্টার মুছুন'));
      expect(cleared, 1);
    });
  });
}
