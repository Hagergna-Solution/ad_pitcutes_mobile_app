import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/primary_button.dart';

class ServiceAgreementPage extends StatefulWidget {
  const ServiceAgreementPage({super.key});

  @override
  State<ServiceAgreementPage> createState() => _ServiceAgreementPageState();
}

class _ServiceAgreementPageState extends State<ServiceAgreementPage> {
  final _signatureCtrl = TextEditingController();
  bool _agreed = false;

  @override
  void dispose() {
    _signatureCtrl.dispose();
    super.dispose();
  }

  bool get _canSign => _agreed && _signatureCtrl.text.trim().isNotEmpty;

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
          'Service Agreement',
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.onSurface,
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
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.md,
              120,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _AgreementCard(),
                const SizedBox(height: AppSpacing.md),
                _SignatureCard(
                  controller: _signatureCtrl,
                  agreed: _agreed,
                  onAgreedChanged: (v) => setState(() => _agreed = v),
                  onTyped: () => setState(() {}),
                ),
              ],
            ),
          ),
          // Sticky bottom bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                MediaQuery.of(context).padding.bottom + AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border(
                  top: BorderSide(
                    color:
                        (Theme.of(context).dividerTheme.color ??
                        Theme.of(context).colorScheme.outlineVariant),
                  ),
                ),
              ),
              child: PrimaryButton(
                label: 'Sign Agreement',
                icon: Icons.draw_outlined,
                onPressed: _canSign ? () => context.go(RouteNames.home) : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AgreementCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color:
              (Theme.of(context).dividerTheme.color ??
              Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Master Service Agreement',
            style: GoogleFonts.oswald(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          _MetaRow('Prepared for:', 'Eleanor Vance'),
          const SizedBox(height: 4),
          _MetaRow('Date:', 'October 24, 2023'),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Divider(
              color:
                  (Theme.of(context).dividerTheme.color ??
                  Theme.of(context).colorScheme.outlineVariant),
            ),
          ),
          _Section(
            number: '1',
            title: 'Scope of Services',
            body:
                'AD Pictures agrees to provide professional photography services as outlined in the booking summary. '
                'Services include full-day coverage, post-production editing, and delivery of a digital gallery within the agreed timeline.',
          ),
          const SizedBox(height: AppSpacing.md),
          _Section(
            number: '2',
            title: 'Compensation & Payment Terms',
            body:
                'Total project value: ETB 45,000. A non-refundable deposit of 50% (ETB 22,500) is due at signing. '
                'Remaining balance is due 7 days before the session date. '
                'Late payments are subject to a 1.5% monthly interest charge.',
          ),
          const SizedBox(height: AppSpacing.md),
          _Section(
            number: '3',
            title: 'Copyright & Usage',
            body:
                'AD Pictures retains full copyright of all images. '
                'The client is granted a non-exclusive, perpetual license for personal use. '
                'Commercial use, publication, or reproduction requires prior written consent.',
          ),
          const SizedBox(height: AppSpacing.md),
          _Section(
            number: '4',
            title: 'Cancellation Policy',
            body:
                'The deposit is non-refundable. Cancellations made within 30 days of the session date forfeit 50% of the total value. '
                'If AD Pictures must cancel, a full refund will be issued and reasonable efforts made to find a replacement.',
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;
  const _MetaRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label ',
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final String number;
  final String title;
  final String body;
  const _Section({
    required this.number,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$number. $title',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          body,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _SignatureCard extends StatelessWidget {
  final TextEditingController controller;
  final bool agreed;
  final ValueChanged<bool> onAgreedChanged;
  final VoidCallback onTyped;

  const _SignatureCard({
    required this.controller,
    required this.agreed,
    required this.onAgreedChanged,
    required this.onTyped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color:
              (Theme.of(context).dividerTheme.color ??
              Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sign Document',
            style: GoogleFonts.oswald(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'TYPE YOUR NAME',
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.6,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 80,
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(
                color:
                    (Theme.of(context).dividerTheme.color ??
                    Theme.of(context).colorScheme.outlineVariant),
              ),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: controller,
              onChanged: (_) => onTyped(),
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 22,
                fontStyle: FontStyle.italic,
                color: Theme.of(context).colorScheme.onSurface,
                letterSpacing: 0.5,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Sign here...',
                hintStyle: GoogleFonts.inter(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          GestureDetector(
            onTap: () => onAgreedChanged(!agreed),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: Checkbox(
                    value: agreed,
                    onChanged: (v) => onAgreedChanged(v ?? false),
                    activeColor: Theme.of(context).colorScheme.primary,
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'I agree to the Terms of Service and acknowledge that this electronic signature is legally binding.',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
