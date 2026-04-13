import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/main_shell.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/primary_button.dart';

class InvoicePaymentDetailPage extends StatelessWidget {
  final String invoiceId;

  const InvoicePaymentDetailPage({super.key, required this.invoiceId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Invoice #$invoiceId'),
        actions: [
          IconButton(icon: const Icon(Icons.download_outlined), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          // Status card with hero
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 21 / 9,
                child: AdCachedImage(
                  url: 'https://images.unsplash.com/photo-1542038784456-1ea8e935640e?w=800',
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        AppColors.backgroundDark.withValues(alpha: 0.9),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: AppSpacing.md,
                left: AppSpacing.md,
                right: AppSpacing.md,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CURRENT STATUS',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      'Partial — Balance Due',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Client info
                Text('Client Information',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                _InfoRow(label: 'Client Name', value: 'Sara K.'),
                _InfoRow(label: 'Client ID', value: 'CLT-2026-0042'),
                _InfoRow(label: 'Billing Address', value: 'Bole, Addis Ababa'),
                const SizedBox(height: AppSpacing.lg),

                // Line items
                Text('Line Items',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Table(
                    columnWidths: const {
                      0: FlexColumnWidth(3),
                      1: FlexColumnWidth(2),
                    },
                    children: [
                      _tableHeader(context),
                      _tableRow(context, 'Logo Concept & Sketching', '\$1,200.00'),
                      _tableRow(context, '3D Motion Graphics', '\$2,800.00'),
                      _tableRow(context, 'Sound Design', '\$500.00'),
                      _tableDivider(),
                      _tableRow(context, 'Subtotal', '\$4,500.00', isBold: false),
                      _tableRow(context, 'Paid to Date', '-\$2,000.00', isNegative: true),
                      _tableRow(context, 'Balance Due', '\$2,500.00', isPrimary: true),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Payment history
                Text('Payment History',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                ExpansionTile(
                  title: const Text('View Payment History'),
                  initiallyExpanded: false,
                  children: [
                    ListTile(
                      title: const Text('Initial Deposit'),
                      subtitle: const Text('Oct 12, 2025'),
                      trailing: Text(
                        '\$2,000.00',
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          color: AppColors.statusGreen,
                        ),
                      ),
                    ),
                    ListTile(
                      title: const Text('Final Payment'),
                      subtitle: const Text('Scheduled Nov 15, 2025'),
                      trailing: Text(
                        '\$2,500.00',
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),

                // Security note
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_outline,
                          size: 12, color: AppColors.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text(
                        'Secured by 256-bit SSL encryption',
                        style: GoogleFonts.inter(
                            fontSize: 11, color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: StickyBottomBar(
        child: PrimaryButton(
          label: 'Pay Balance Now — \$2,500.00',
          icon: Icons.payment_outlined,
          onPressed: () {},
        ),
      ),
    );
  }

  TableRow _tableHeader(BuildContext context) {
    return TableRow(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.outlineVariant)),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text('Description',
              style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurfaceVariant)),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text('Amount',
              textAlign: TextAlign.right,
              style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurfaceVariant)),
        ),
      ],
    );
  }

  TableRow _tableRow(
    BuildContext context,
    String label,
    String value, {
    bool isBold = true,
    bool isPrimary = false,
    bool isNegative = false,
  }) {
    return TableRow(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.outlineVariant.withValues(alpha: 0.5)),
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(label,
              style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: isBold || isPrimary ? FontWeight.w600 : FontWeight.w400)),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.inter(
              fontSize: isPrimary ? 15 : 13,
              fontWeight: isPrimary ? FontWeight.w800 : FontWeight.w500,
              color: isPrimary
                  ? AppColors.primary
                  : isNegative
                      ? AppColors.statusGreen
                      : null,
            ),
          ),
        ),
      ],
    );
  }

  TableRow _tableDivider() {
    return const TableRow(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.outlineVariant)),
      ),
      children: [SizedBox(height: 1), SizedBox(height: 1)],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: GoogleFonts.inter(
                fontSize: 13, color: AppColors.onSurfaceVariant),
          ),
          Text(value,
              style: GoogleFonts.inter(
                  fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
