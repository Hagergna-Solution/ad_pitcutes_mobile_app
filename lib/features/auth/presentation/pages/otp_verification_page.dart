import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/ad_app_bar.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/shutter_arc_background.dart';
import '../providers/otp_timer_provider.dart';
import '../widgets/otp_input_grid.dart';

class OtpVerificationPage extends ConsumerStatefulWidget {
  final String phone;

  const OtpVerificationPage({super.key, required this.phone});

  @override
  ConsumerState<OtpVerificationPage> createState() =>
      _OtpVerificationPageState();
}

class _OtpVerificationPageState extends ConsumerState<OtpVerificationPage> {
  String _otp = '';
  final bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(otpTimerProvider.notifier).start();
    });
  }

  @override
  Widget build(BuildContext context) {
    final seconds = ref.watch(otpTimerProvider);
    final isExpired = seconds <= 0;

    return Scaffold(
      appBar: const AdAppBar(title: 'Verify OTP'),
      body: Stack(
        children: [
          const ShutterArcBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.xl),

                  // Icon
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer20,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.primary,
                      size: 36,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  Text(
                    'Enter Verification Code',
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.phone.isNotEmpty
                        ? 'We sent a 6-digit code to ${widget.phone}'
                        : 'We sent a 6-digit code to your contact',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.onSurfaceVariant),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  OtpInputGrid(
                    onCompleted: (otp) => setState(() => _otp = otp),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Timer
                  if (!isExpired)
                    Text(
                      'Resend code in ${_formatSeconds(seconds)}',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: AppColors.onSurfaceVariant,
                      ),
                    )
                  else
                    TextButton(
                      onPressed: () {
                        ref.read(otpTimerProvider.notifier).start();
                      },
                      child: const Text('Resend Code'),
                    ),

                  const Spacer(),

                  PrimaryButton(
                    label: 'Verify & Continue',
                    onPressed: _otp.length == 6 ? () {} : null,
                    isLoading: _isLoading,
                    icon: Icons.arrow_forward,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatSeconds(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
