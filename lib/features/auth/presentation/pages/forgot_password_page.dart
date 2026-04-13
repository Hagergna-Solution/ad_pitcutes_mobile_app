import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/ad_app_bar.dart';
import '../../../../core/widgets/ad_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/shutter_arc_background.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  int _selectedMethod = 0; // 0=email, 1=sms
  final bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdAppBar(title: 'Reset Password'),
      body: Stack(
        children: [
          const ShutterArcBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.xl),

                  // Brand header
                  Center(
                    child: Text(
                      'ADPICTURES',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                        letterSpacing: 3.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  Text('Forgot Password?',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Text(
                    'Choose how you want to receive your reset code',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Method toggle
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('Send via Email'), icon: Icon(Icons.mail_outline, size: 16)),
                      ButtonSegment(value: 1, label: Text('Send via SMS'), icon: Icon(Icons.sms_outlined, size: 16)),
                    ],
                    selected: {_selectedMethod},
                    onSelectionChanged: (v) =>
                        setState(() => _selectedMethod = v.first),
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith((s) {
                        if (s.contains(WidgetState.selected)) {
                          return AppColors.primary;
                        }
                        return AppColors.primaryContainer5;
                      }),
                      foregroundColor: WidgetStateProperty.resolveWith((s) {
                        if (s.contains(WidgetState.selected)) {
                          return AppColors.onPrimary;
                        }
                        return AppColors.onSurfaceVariant;
                      }),
                      side: WidgetStateProperty.all(
                        const BorderSide(color: AppColors.outlineVariant),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  AdTextField(
                    label: _selectedMethod == 0 ? 'Email Address' : 'Phone Number',
                    hint: _selectedMethod == 0
                        ? 'you@example.com'
                        : '+251 9XX XXX XXXX',
                    controller: _emailController,
                    keyboardType: _selectedMethod == 0
                        ? TextInputType.emailAddress
                        : TextInputType.phone,
                    prefixIcon: Icon(
                      _selectedMethod == 0
                          ? Icons.mail_outline
                          : Icons.phone_outlined,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  PrimaryButton(
                    label: 'Send Code',
                    onPressed: () {},
                    isLoading: _isLoading,
                    icon: Icons.key_outlined,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
