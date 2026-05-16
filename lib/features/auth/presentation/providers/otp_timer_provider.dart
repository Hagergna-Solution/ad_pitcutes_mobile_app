import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpTimerNotifier extends StateNotifier<int> {
  Timer? _timer;

  OtpTimerNotifier() : super(60);

  void start() {
    _timer?.cancel();
    state = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state <= 0) {
        timer.cancel();
      } else {
        state = state - 1;
      }
    });
  }

  void reset() {
    _timer?.cancel();
    state = 60;
  }

  bool get isExpired => state <= 0;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final otpTimerProvider =
    StateNotifierProvider.autoDispose<OtpTimerNotifier, int>(
      (ref) => OtpTimerNotifier(),
    );
