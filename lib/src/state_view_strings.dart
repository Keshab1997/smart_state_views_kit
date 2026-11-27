import 'package:flutter/foundation.dart';

/// Localized strings for [smart_state_views_kit] (`en` and `bn`).
@immutable
class StateViewStrings {
  const StateViewStrings({
    required this.loadingSemanticLabel,
    required this.emptyTitle,
    required this.emptySubtitle,
    required this.noSearchResultsTitle,
    required this.noSearchResultsSubtitle,
    required this.clearSearchLabel,
    required this.errorTitle,
    required this.errorSubtitle,
    required this.offlineTitle,
    required this.offlineSubtitle,
    required this.retryLabel,
    required this.showDetailsLabel,
    required this.hideDetailsLabel,
  });

  const StateViewStrings.en()
      : loadingSemanticLabel = 'Loading content',
        emptyTitle = 'Nothing here yet',
        emptySubtitle = 'Add your first item to see it appear right here.',
        noSearchResultsTitle = 'No matching results',
        noSearchResultsSubtitle =
            'Try a different keyword or clear the active filters.',
        clearSearchLabel = 'Clear filters',
        errorTitle = 'Something went wrong',
        errorSubtitle = 'Could not load the latest data. Please try again.',
        offlineTitle = 'You appear to be offline',
        offlineSubtitle =
            'Check your internet connection and tap Retry when ready.',
        retryLabel = 'Retry',
        showDetailsLabel = 'Technical details',
        hideDetailsLabel = 'Hide details';

  const StateViewStrings.bn()
      : loadingSemanticLabel = 'তথ্য লোড হচ্ছে',
        emptyTitle = 'এখনো কোনো তথ্য নেই',
        emptySubtitle = 'নতুন তথ্য যোগ করলে তা এখানে দেখতে পাবেন।',
        noSearchResultsTitle = 'কোনো ফলাফল পাওয়া যায়নি',
        noSearchResultsSubtitle =
            'অন্য শব্দ দিয়ে খুঁজুন অথবা চালু থাকা ফিল্টার মুছে দিন।',
        clearSearchLabel = 'ফিল্টার মুছুন',
        errorTitle = 'কিছু একটা সমস্যা হয়েছে',
        errorSubtitle = 'তথ্য লোড করা যায়নি। অনুগ্রহ করে আবার চেষ্টা করুন।',
        offlineTitle = 'ইন্টারনেট সংযোগ নেই',
        offlineSubtitle = 'আপনার ইন্টারনেট সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।',
        retryLabel = 'আবার চেষ্টা করুন',
        showDetailsLabel = 'বিস্তারিত ত্রুটি',
        hideDetailsLabel = 'বিস্তারিত লুকান';

  factory StateViewStrings.of({required bool isBangla}) =>
      isBangla ? const StateViewStrings.bn() : const StateViewStrings.en();

  final String loadingSemanticLabel;
  final String emptyTitle;
  final String emptySubtitle;
  final String noSearchResultsTitle;
  final String noSearchResultsSubtitle;
  final String clearSearchLabel;
  final String errorTitle;
  final String errorSubtitle;
  final String offlineTitle;
  final String offlineSubtitle;
  final String retryLabel;
  final String showDetailsLabel;
  final String hideDetailsLabel;
}
