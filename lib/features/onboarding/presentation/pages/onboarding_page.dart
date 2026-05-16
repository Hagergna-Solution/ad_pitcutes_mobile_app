import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/shutter_arc_background.dart';
import '../../providers/onboarding_provider.dart';
import '../widgets/onboarding_slide.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _controller = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentPage < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _finish(BuildContext context) async {
    await ref.read(onboardingProvider.notifier).markComplete();
    if (context.mounted) context.go(RouteNames.guestHome);
  }

  Future<void> _signIn(BuildContext context) async {
    await ref.read(onboardingProvider.notifier).markComplete();
    if (context.mounted) context.go(RouteNames.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          const ShutterArcBackground(),

          SafeArea(
            child: Column(
              children: [
                // Skip button row
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: AppSpacing.md,
                      top: AppSpacing.sm,
                    ),
                    child: TextButton(
                      onPressed: () => _finish(context),
                      child: Text(
                        'Skip',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                  ),
                ),

                // Page content
                Expanded(
                  child: PageView(
                    controller: _controller,
                    onPageChanged: (i) => setState(() => _currentPage = i),
                    children: [
                      OnboardingSlide(
                        headline: 'Welcome to AD Pictures',
                        body:
                            'Ethiopia\'s premier photography studio — where every frame is a work of art.',
                        content: _LogoContent(),
                      ),
                      OnboardingSlide(
                        headline: 'Every Moment, Masterfully Captured',
                        body:
                            'From intimate weddings to grand events — we tell your story through light.',
                        content: _ServicesGrid(),
                      ),
                      OnboardingSlide(
                        headline: 'Your Story Begins Here',
                        body:
                            'Book a session, explore our portfolio, or log in to your client portal.',
                        content: _FeatureChecklist(),
                      ),
                    ],
                  ),
                ),

                // Dot indicators
                _DotIndicator(currentPage: _currentPage, pageCount: 3),
                const SizedBox(height: AppSpacing.lg),

                // Action buttons
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                  ),
                  child: _currentPage < 2
                      ? PrimaryButton(
                          label: 'Next',
                          onPressed: _next,
                          icon: Icons.arrow_forward,
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PrimaryButton(
                              label: 'Get Started',
                              onPressed: () => _finish(context),
                              icon: Icons.arrow_forward,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            TextButton(
                              onPressed: () => _signIn(context),
                              child: Text(
                                'Already have an account? Sign In',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                ),

                SizedBox(
                  height: MediaQuery.of(context).padding.bottom + AppSpacing.lg,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Slide content widgets ──────────────────────────────────────────────────

class _LogoContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 240,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            boxShadow: [
              BoxShadow(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.20),
                blurRadius: 40,
                spreadRadius: 4,
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/images/ad_pictures_logo.jpg',
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'THINK  ·  IMAGINE  ·  CREATE',
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 3,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}

class _ServicesGrid extends StatelessWidget {
  static const _services = [
    (icon: Icons.favorite, label: 'Weddings'),
    (icon: Icons.local_florist, label: 'Pre-wedding'),
    (icon: Icons.celebration, label: 'Mesk'),
    (icon: Icons.school, label: 'Graduation'),
    (icon: Icons.business_center, label: 'Corporate'),
    (icon: Icons.person_outline, label: 'Portrait'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: AppSpacing.sm,
        crossAxisSpacing: AppSpacing.sm,
        childAspectRatio: 1.5,
        children: _services
            .map((s) => _ServiceTile(icon: s.icon, label: s.label))
            .toList(),
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ServiceTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureChecklist extends StatelessWidget {
  static const _items = [
    'Premium editing & retouching',
    'High-resolution digital galleries',
    'Custom archival prints',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  Icons.check,
                  color: Theme.of(context).colorScheme.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  item,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ── Dot indicator ──────────────────────────────────────────────────────────

class _DotIndicator extends StatelessWidget {
  final int currentPage;
  final int pageCount;

  const _DotIndicator({required this.currentPage, required this.pageCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(pageCount, (i) {
        final isActive = i == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.primary.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          ),
        );
      }),
    );
  }
}
