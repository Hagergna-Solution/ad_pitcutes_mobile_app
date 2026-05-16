import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_app_bar.dart';
import '../../../../core/widgets/ad_text_field.dart';
import '../../../../core/widgets/booking_progress_bar.dart';
import '../../../../core/widgets/service_card.dart';

class ServiceCatalogPage extends StatefulWidget {
  const ServiceCatalogPage({super.key});

  @override
  State<ServiceCatalogPage> createState() => _ServiceCatalogPageState();
}

class _ServiceCatalogPageState extends State<ServiceCatalogPage> {
  final _searchController = TextEditingController();
  int _selectedFilter = 0;
  static const _filters = [
    'All Services',
    'Weddings',
    'Commercial',
    'Portrait',
    'Events',
  ];

  static const _services = [
    (
      id: '1',
      title: 'Wedding Premiere',
      category: 'Weddings',
      price: 'ETB 12,500',
      description:
          'Full-day coverage with 2 photographers, engagement session & premium album.',
      image:
          'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=600',
    ),
    (
      id: '2',
      title: 'Commercial & Brand',
      category: 'Commercial',
      price: 'ETB 8,500',
      description:
          'Product, brand identity, and advertising photography for businesses.',
      image: 'https://images.unsplash.com/photo-1542744094-3a31f272c490?w=600',
    ),
    (
      id: '3',
      title: 'Signature Portrait',
      category: 'Portrait',
      price: 'ETB 4,200',
      description:
          'Studio portrait session with professional lighting setup and retouching.',
      image:
          'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=600',
    ),
    (
      id: '4',
      title: 'Event Coverage',
      category: 'Events',
      price: 'ETB 6,000',
      description:
          'Corporate conferences, award nights, and private celebrations.',
      image:
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=600',
    ),
    (
      id: '5',
      title: 'Fashion & Editorial',
      category: 'Commercial',
      price: 'ETB 9,800',
      description:
          'High-concept editorial shoots for magazines, lookbooks, and campaigns.',
      image:
          'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=600',
    ),
    (
      id: '6',
      title: 'Outdoor & Lifestyle',
      category: 'Portrait',
      price: 'ETB 3,800',
      description:
          'Natural-light sessions at curated locations around Addis Ababa.',
      image:
          'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=600',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedFilter == 0
        ? _services
        : _services
              .where((s) => s.category == _filters[_selectedFilter])
              .toList();

    return Scaffold(
      appBar: const AdAppBar(title: 'Book a Service'),
      body: Column(
        children: [
          // Progress bar
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: const BookingProgressBar(currentStep: 1, totalSteps: 5),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              children: [
                const SizedBox(height: AppSpacing.sm),

                // Search
                AdTextField(
                  hint: 'Search services...',
                  controller: _searchController,
                  prefixIcon: const Icon(Icons.search),
                ),
                const SizedBox(height: AppSpacing.md),

                // Filter chips
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _filters.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final isSelected = _selectedFilter == index;
                      return FilterChip(
                        label: Text(_filters[index]),
                        selected: isSelected,
                        onSelected: (_) =>
                            setState(() => _selectedFilter = index),
                        selectedColor: AppColors.primary,
                        checkmarkColor: AppColors.onPrimary,
                        side: isSelected
                            ? BorderSide.none
                            : const BorderSide(color: AppColors.outlineVariant),
                        labelStyle: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? AppColors.onPrimary
                              : AppColors.onSurfaceVariant,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Service cards
                ...filtered.map(
                  (service) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: ServiceCard(
                      title: service.title,
                      category: service.category,
                      priceFrom: service.price,
                      imageUrl: service.image,
                      description: service.description,
                      onSelect: () => context.push(
                        '${RouteNames.bookings}/catalog/${service.id}',
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.bottomNavPadding),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
