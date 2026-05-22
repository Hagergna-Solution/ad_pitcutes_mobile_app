import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/main_shell.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/ad_card.dart';
import '../../../../core/widgets/ad_eyebrow.dart';
import '../../../../core/widgets/ad_status_pill.dart';

class MyProjectsPage extends StatefulWidget {
  const MyProjectsPage({super.key});

  @override
  State<MyProjectsPage> createState() => _MyProjectsPageState();
}

class _MyProjectsPageState extends State<MyProjectsPage> {
  _Tab _tab = _Tab.active;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                gradient: RadialGradient(
                  center: const Alignment(0, -1.2),
                  radius: 0.95,
                  colors: [
                    Theme.of(context).colorScheme.primary.withValues(
                      alpha: Theme.of(context).brightness == Brightness.dark
                          ? 0.10
                          : 0.05,
                    ),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'My Projects',
                          style: GoogleFonts.oswald(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.primary,
                            letterSpacing: 0.5,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.tune,
                            color: Theme.of(context).colorScheme.primary,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
                    child: _SegmentedTabs(
                      value: _tab,
                      onChanged: (v) => setState(() => _tab = v),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  sliver: _tab == _Tab.active
                      ? const _ActiveList()
                      : const _PastList(),
                ),
                const SliverToBoxAdapter(child: BottomNavSpacer()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _Tab { active, past }

// ─── Segmented tab bar ────────────────────────────────────────────────────────

class _SegmentedTabs extends StatelessWidget {
  final _Tab value;
  final ValueChanged<_Tab> onChanged;

  const _SegmentedTabs({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.16),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _Segment(
              label: 'Active',
              badge: '2',
              active: value == _Tab.active,
              onTap: () => onChanged(_Tab.active),
            ),
          ),
          Expanded(
            child: _Segment(
              label: 'Past',
              badge: '6',
              active: value == _Tab.past,
              onTap: () => onChanged(_Tab.past),
            ),
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  final String label;
  final String badge;
  final bool active;
  final VoidCallback onTap;

  const _Segment({
    required this.label,
    required this.badge,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: active
                    ? Colors.white
                    : Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              badge,
              style: GoogleFonts.inter(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
                color: active
                    ? Colors.white.withValues(alpha: 0.7)
                    : Theme.of(
                        context,
                      ).colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Active list ──────────────────────────────────────────────────────────────

class _ActiveList extends StatelessWidget {
  const _ActiveList();

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate.fixed([
        _ProjectHero(
          name: 'Wedding · Sara & Yonas',
          id: 'ORD-2024-0051',
          imageUrl:
              'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=800',
          status: AdStatus.progress,
          phases: const [
            _Phase('Wedding Day', 0.88, AdStatus.ready),
            _Phase('Pre-Wedding', 0.84, AdStatus.ready),
            _Phase('Mesk Photo', 0.42, AdStatus.editing),
          ],
        ),
        const SizedBox(height: 12),
        _ProjectHero(
          name: 'Fashion Editorial',
          id: 'ORD-2025-0188',
          imageUrl:
              'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=800',
          status: AdStatus.progress,
          phases: const [_Phase('Editorial Shoot', 0.72, AdStatus.editing)],
        ),
      ]),
    );
  }
}

class _Phase {
  final String name;
  final double progress;
  final AdStatus status;
  const _Phase(this.name, this.progress, this.status);
}

class _ProjectHero extends StatelessWidget {
  final String name;
  final String id;
  final String imageUrl;
  final AdStatus status;
  final List<_Phase> phases;

  const _ProjectHero({
    required this.name,
    required this.id,
    required this.imageUrl,
    required this.status,
    required this.phases,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: GestureDetector(
        onTap: () => context.push('${RouteNames.orders}/$id'),
        child: Container(
          decoration: BoxDecoration(
            color:
                (Theme.of(context).cardTheme.color ??
                Theme.of(context).colorScheme.surfaceContainerHighest),
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Photo banner with overlay
              AspectRatio(
                aspectRatio: 2 / 1,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AdCachedImage(url: imageUrl, fit: BoxFit.cover),
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0.3, 1.0],
                          colors: [Colors.transparent, Color(0xEB0A0606)],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 14,
                      left: 14,
                      child: AdStatusPill(status: status),
                    ),
                    Positioned(
                      top: 14,
                      right: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          id,
                          style: GoogleFonts.robotoMono(
                            fontSize: 9,
                            letterSpacing: 1.2,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 14,
                      right: 16,
                      child: Text(
                        name,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          shadows: const [
                            Shadow(blurRadius: 6, color: Colors.black54),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Phase progress rows
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(
                  children: [
                    for (var i = 0; i < phases.length; i++) ...[
                      if (i > 0)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Divider(
                            color:
                                (Theme.of(context).dividerTheme.color ??
                                Theme.of(context).colorScheme.outlineVariant),
                            height: 1,
                          ),
                        )
                      else
                        const SizedBox(height: 4),
                      _PhaseRow(phase: phases[i]),
                    ],
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'View live →',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhaseRow extends StatelessWidget {
  final _Phase phase;
  const _PhaseRow({required this.phase});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              phase.name,
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Text(
              '${(phase.progress * 100).round()}%',
              style: GoogleFonts.robotoMono(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 4,
            child: Stack(
              children: [
                Container(color: Theme.of(context).colorScheme.outlineVariant),
                FractionallySizedBox(
                  widthFactor: phase.progress.clamp(0, 1),
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.flameMid,
                          AppColors.flameWarm,
                          AppColors.flameEnd,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Past list (recent deliveries grid) ───────────────────────────────────────

class _PastList extends StatelessWidget {
  const _PastList();

  static const _items = <_PastItem>[
    _PastItem(
      name: 'Brand Lookbook',
      date: 'MAR 2025',
      url: 'https://images.unsplash.com/photo-1542744094-3a31f272c490?w=600',
    ),
    _PastItem(
      name: 'Portrait Series',
      date: 'FEB 2025',
      url: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=600',
    ),
    _PastItem(
      name: 'Corporate Event',
      date: 'JAN 2025',
      url: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=600',
    ),
    _PastItem(
      name: 'Editorial Shoot',
      date: 'DEC 2024',
      url: 'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=600',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate.fixed([
        const AdEyebrow('Recent deliveries'),
        const SizedBox(height: 12),
        AdCard(
          padding: const EdgeInsets.all(8),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemCount: _items.length,
            itemBuilder: (_, i) => _PastTile(item: _items[i]),
          ),
        ),
      ]),
    );
  }
}

class _PastItem {
  final String name;
  final String date;
  final String url;
  const _PastItem({required this.name, required this.date, required this.url});
}

class _PastTile extends StatelessWidget {
  final _PastItem item;
  const _PastTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AdCachedImage(url: item.url, fit: BoxFit.cover),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.5, 1.0],
                colors: [Colors.transparent, Color(0xEB0A0606)],
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.name,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.date,
                  style: GoogleFonts.inter(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.0,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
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
