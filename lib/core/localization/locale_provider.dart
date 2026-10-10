import 'package:flutter_riverpod/flutter_riverpod.dart';

class LocaleNotifier extends StateNotifier<String> {
  LocaleNotifier() : super('en'); // Default language is English

  void setLocale(String langCode) {
    state = langCode;
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, String>((ref) {
  return LocaleNotifier();
});
