import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/primary_button.dart';

class SetPasswordPage extends StatefulWidget {
  const SetPasswordPage({super.key});

  @override
  State<SetPasswordPage> createState() => _SetPasswordPageState();
}

class _SetPasswordPageState extends State<SetPasswordPage> {
  final _newPasswordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _showNew = false;
  bool _showConfirm = false;

  bool get _hasLength => _newPasswordCtrl.text.length >= 8;
  bool get _hasUpper => _newPasswordCtrl.text.contains(RegExp(r'[A-Z]'));
  bool get _hasNumOrSymbol =>
      _newPasswordCtrl.text.contains(RegExp(r'[0-9!@#\$%^&*]'));
  int get _strength =>
      [_hasLength, _hasUpper, _hasNumOrSymbol].where((c) => c).length;

  @override
  void dispose() {
    _newPasswordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'AD Pictures',
          style: GoogleFonts.oswald(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.onSurface,
            letterSpacing: 1,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'ID: 2849',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color:
                (Theme.of(context).dividerTheme.color ??
                Theme.of(context).colorScheme.outlineVariant),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Set your password',
                style: GoogleFonts.oswald(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Welcome, Sarah. Let\'s secure your account.',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              _FieldLabel('New password'),
              const SizedBox(height: 6),
              _PasswordField(
                controller: _newPasswordCtrl,
                hint: 'Enter new password',
                show: _showNew,
                onToggle: () => setState(() => _showNew = !_showNew),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.sm),
              _StrengthMeter(strength: _strength),
              const SizedBox(height: AppSpacing.sm),
              _Requirement(met: _hasLength, label: 'At least 8 characters'),
              const SizedBox(height: 6),
              _Requirement(met: _hasUpper, label: 'One uppercase letter'),
              const SizedBox(height: 6),
              _Requirement(met: _hasNumOrSymbol, label: 'One number or symbol'),
              const SizedBox(height: AppSpacing.lg),

              _FieldLabel('Confirm password'),
              const SizedBox(height: 6),
              _PasswordField(
                controller: _confirmCtrl,
                hint: 'Re-enter password',
                show: _showConfirm,
                onToggle: () => setState(() => _showConfirm = !_showConfirm),
                onChanged: (_) => setState(() {}),
              ),

              const Spacer(),
              PrimaryButton(
                label: 'Set Password & Continue',
                icon: Icons.arrow_forward,
                onPressed: () => context.go(RouteNames.agreement),
              ),
              SizedBox(
                height: MediaQuery.of(context).padding.bottom + AppSpacing.md,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.6,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool show;
  final VoidCallback onToggle;
  final ValueChanged<String> onChanged;

  const _PasswordField({
    required this.controller,
    required this.hint,
    required this.show,
    required this.onToggle,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color:
              (Theme.of(context).dividerTheme.color ??
              Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          Icon(
            Icons.lock_outline,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: !show,
              onChanged: onChanged,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hint,
                hintStyle: GoogleFonts.inter(
                  fontSize: 14,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
                ),
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          IconButton(
            onPressed: onToggle,
            icon: Icon(
              show ? Icons.visibility_outlined : Icons.visibility_off_outlined,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: 18,
            ),
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(minWidth: 44, minHeight: 44),
          ),
        ],
      ),
    );
  }
}

class _StrengthMeter extends StatelessWidget {
  final int strength; // 0–3
  const _StrengthMeter({required this.strength});

  Color _segmentColor(BuildContext context, int index) {
    if (index >= strength) {
      return (Theme.of(context).dividerTheme.color ??
          Theme.of(context).colorScheme.outlineVariant);
    }
    if (strength == 1) return Theme.of(context).colorScheme.primary;
    if (strength == 2) return AppColors.statusProgress;
    return AppColors.statusComplete;
  }

  String get _label {
    if (strength == 0) return '';
    if (strength == 1) return 'WEAK';
    if (strength == 2) return 'FAIR';
    return 'STRONG';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
          4,
          (i) => Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
              decoration: BoxDecoration(
                color: _segmentColor(context, i),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
        if (strength > 0) ...[
          const SizedBox(width: 8),
          Text(
            _label,
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: _segmentColor(context, 0),
            ),
          ),
        ],
      ],
    );
  }
}

class _Requirement extends StatelessWidget {
  final bool met;
  final String label;
  const _Requirement({required this.met, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          met ? Icons.check_circle : Icons.radio_button_unchecked,
          size: 16,
          color: met
              ? AppColors.statusComplete
              : Theme.of(
                  context,
                ).colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: met
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
