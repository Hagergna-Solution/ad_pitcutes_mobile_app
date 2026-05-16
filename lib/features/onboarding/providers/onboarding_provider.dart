import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kOnboardingKey = 'onboarding_complete';

class OnboardingNotifier extends StateNotifier<bool> {
  OnboardingNotifier() : super(false);

  void initFromPrefs(bool value) => state = value;

  Future<void> markComplete() async {
    state = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kOnboardingKey, true);
  }
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, bool>(
  (_) => OnboardingNotifier(),
);
