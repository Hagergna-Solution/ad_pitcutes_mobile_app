import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/routes/main_shell.dart';
import '../../../../core/widgets/ad_app_bar.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/booking_progress_bar.dart';
import '../../../../core/widgets/primary_button.dart';

class BookingReviewPaymentPage extends StatefulWidget {
  const BookingReviewPaymentPage({super.key});

  @override
  State<BookingReviewPaymentPage> createState() =>
      _BookingReviewPaymentPageState();
}

class _BookingReviewPaymentPageState extends State<BookingReviewPaymentPage> {
  int _paymentOption = 0; // 0=full, 1=50%
  int _paymentProvider = 1; // 0=chapa, 1=telebirr

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdAppBar(title: 'Review & Payment'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: const BookingProgressBar(currentStep: 4, totalSteps: 5),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              children: [
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Your Booking Summary',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.sm),

                // Summary card
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(color: AppColors.outlineVariant),
                    boxShadow: AppColors.cardGlowShadow,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      AspectRatio(
                        aspectRatio: 16 / 7,
                        child: AdCachedImage(
                          url:
                              'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=600',
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          children: [
                            _DetailRow(
                              icon: Icons.camera_alt_outlined,
                              label: 'Service',
                              value: 'Professional Photoshoot',
                            ),
                            _DetailRow(
                              icon: Icons.calendar_today_outlined,
                              label: 'Date',
                              value: 'Oct 24, 2025',
                            ),
                            _DetailRow(
                              icon: Icons.timer_outlined,
                              label: 'Duration',
                              value: '4 Hours',
                            ),
                            _DetailRow(
                              icon: Icons.location_on_outlined,
                              label: 'Location',
                              value: 'Bole, Addis Ababa',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Total amount
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer5,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.35),
                    ),
                    boxShadow: AppColors.cardGlowShadow,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Amount',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'ETB 11,850',
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Payment options
                Text(
                  'Payment Options',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    _PaymentOptionCard(
                      title: 'Pay in Full',
                      subtitle: 'ETB 11,850',
                      selected: _paymentOption == 0,
                      onTap: () => setState(() => _paymentOption = 0),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _PaymentOptionCard(
                      title: '50% Now',
                      subtitle: 'ETB 5,925',
                      selected: _paymentOption == 1,
                      onTap: () => setState(() => _paymentOption = 1),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                // Payment provider
                Text(
                  'Select Provider',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                _ProviderTile(
                  name: 'Chapa Payment',
                  description: 'Fast & Secure Checkout',
                  iconPath: 'assets/icons/chapa_logo.svg',
                  selected: _paymentProvider == 0,
                  onTap: () => setState(() => _paymentProvider = 0),
                ),
                const SizedBox(height: AppSpacing.sm),
                _ProviderTile(
                  name: 'Telebirr',
                  description: 'Mobile Money',
                  iconPath: 'assets/icons/telebirr_logo.svg',
                  selected: _paymentProvider == 1,
                  onTap: () => setState(() => _paymentProvider = 1),
                ),
                const SizedBox(height: AppSpacing.md),

                // Contract notice
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer5,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColors.primary,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'By proceeding, you agree to the service contract terms.',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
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
          label: 'Sign & Pay ETB 11,850',
          onPressed: () =>
              context.push('${RouteNames.bookings}/${RouteNames.confirmation}'),
          icon: Icons.lock_outline,
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentOptionCard({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primaryContainer20
                : AppColors.primaryContainer5,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.outlineVariant,
              width: selected ? 1.5 : 1,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.20),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  _RadioDot(selected: selected),
                ],
              ),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProviderTile extends StatelessWidget {
  final String name;
  final String description;
  final String iconPath;
  final bool selected;
  final VoidCallback onTap;

  const _ProviderTile({
    required this.name,
    required this.description,
    required this.iconPath,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primaryContainer20
              : AppColors.primaryContainer5,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.20),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            SvgPicture.asset(iconPath, height: 28),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    description,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            _RadioDot(selected: selected),
          ],
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  final bool selected;

  const _RadioDot({required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.outlineVariant,
          width: 2,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}
