import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/main_shell.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_card.dart';
import '../../../../core/widgets/ad_count_up.dart';
import '../../../../core/widgets/ad_eyebrow.dart';
import '../../../../core/widgets/ad_icon_tile.dart';
import '../../../../core/widgets/ad_logo.dart';
import '../../../../core/widgets/ad_progress_ring.dart';
import '../../../../core/widgets/ad_status_pill.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Top red glow
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -1.2),
                  radius: 0.95,
                  colors: [
                    Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.12),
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
                const SliverToBoxAdapter(child: _CompactHeader()),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate.fixed([
                      _ActiveOrderCard(),
                      const SizedBox(height: 16),
                      _PhaseTimelineCard(),
                      const SizedBox(height: 20),
                      _EventsSection(),
                      const SizedBox(height: 20),
                      _QuickActionsRow(),
                      const SizedBox(height: 24),
                      const BottomNavSpacer(),
                    ]),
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

// ─── Header ───────────────────────────────────────────────────────────────────

class _CompactHeader extends StatelessWidget {
  const _CompactHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 6, 18, 8),
      child: Row(
        children: [
          const AdLogo(width: 84, showTagline: false),
          const Spacer(),
          IconButton(
            onPressed: () => context.push('/chat/ORD-2024-0051'),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  Icons.chat_bubble_outline,
                  color: Theme.of(context).colorScheme.primary,
                  size: 22,
                ),
                Positioned(
                  top: -2,
                  right: -2,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => context.push(RouteNames.notifications),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            icon: Icon(
              Icons.notifications_none,
              color: Theme.of(context).colorScheme.onSurface,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Active order hero ────────────────────────────────────────────────────────

class _ActiveOrderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AdCard(
      accent: true,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          AdProgressRing(
            value: 62,
            size: 108,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AdCountUp(
                  to: 62,
                  suffix: '%',
                  style: GoogleFonts.oswald(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurface,
                    height: 1,
                  ),
                ),
                Text(
                  'COMPLETE',
                  style: GoogleFonts.inter(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    letterSpacing: 1.6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AdEyebrow('Active order'),
                const SizedBox(height: 6),
                Text(
                  'ORD-2024-0051',
                  style: GoogleFonts.oswald(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 10),
                const AdStatusPill(status: AdStatus.editing),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 13,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Delivers 10 Mar 2025',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Phase timeline (5-phase compressed) ──────────────────────────────────────

class _PhaseTimelineCard extends StatelessWidget {
  static const _phases = <(_PhaseState, String)>[
    (_PhaseState.done, 'Book'),
    (_PhaseState.done, 'Shoot'),
    (_PhaseState.active, 'Edit'),
    (_PhaseState.next, 'Review'),
    (_PhaseState.next, 'Deliver'),
  ];

  @override
  Widget build(BuildContext context) {
    return AdCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const AdEyebrow('Timeline'),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '06',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Text(
                    ' of 10',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 8,
              child: Stack(
                children: [
                  Container(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                  FractionallySizedBox(
                    widthFactor: 0.6,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.flameStart,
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
          const SizedBox(height: 14),
          Row(
            children: _phases.map((p) {
              final state = p.$1;
              final label = p.$2;
              final dotColor = state == _PhaseState.next
                  ? Theme.of(context).colorScheme.outlineVariant
                  : Theme.of(context).colorScheme.primary;
              return Expanded(
                child: Column(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                        boxShadow: state == _PhaseState.active
                            ? [
                                BoxShadow(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withValues(alpha: 0.25),
                                  blurRadius: 0,
                                  spreadRadius: 4,
                                ),
                              ]
                            : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      label,
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: state == _PhaseState.active
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: state == _PhaseState.next
                            ? Theme.of(context).colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.5)
                            : state == _PhaseState.active
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

enum _PhaseState { done, active, next }

// ─── Events ───────────────────────────────────────────────────────────────────

class _EventsSection extends StatefulWidget {
  @override
  State<_EventsSection> createState() => _EventsSectionState();
}

class _EventsSectionState extends State<_EventsSection> {
  String? _expanded;

  static const _events = <_Event>[
    _Event(
      id: 'eng',
      name: 'Engagement',
      date: 'Oct 12',
      icon: Icons.favorite_outline,
      status: AdStatus.complete,
      tint: Color(0xFF7A3F31),
    ),
    _Event(
      id: 'wed',
      name: 'Wedding Day',
      date: 'Feb 15',
      icon: Icons.celebration_outlined,
      status: AdStatus.complete,
      tint: Color(0xFFC9967A),
    ),
    _Event(
      id: 'msk',
      name: 'Mesk Photo',
      date: 'Mar 03',
      icon: Icons.school_outlined,
      status: AdStatus.editing,
      tint: Color(0xFF8A5530),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const AdEyebrow('Events'),
            Text(
              '${_events.length} booked',
              style: GoogleFonts.inter(
                fontSize: 11,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ..._events.map((e) {
          final open = _expanded == e.id;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _EventRow(
              event: e,
              expanded: open,
              onTap: () => setState(() => _expanded = open ? null : e.id),
            ),
          );
        }),
      ],
    );
  }
}

class _Event {
  final String id;
  final String name;
  final String date;
  final IconData icon;
  final AdStatus status;
  final Color tint;
  const _Event({
    required this.id,
    required this.name,
    required this.date,
    required this.icon,
    required this.status,
    required this.tint,
  });
}

class _EventRow extends StatelessWidget {
  final _Event event;
  final bool expanded;
  final VoidCallback onTap;

  const _EventRow({
    required this.event,
    required this.expanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color:
            (Theme.of(context).cardTheme.color ??
            Theme.of(context).colorScheme.surfaceContainerHighest),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: expanded
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.3)
              : Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    // Photo-mock thumbnail
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: RadialGradient(
                          center: const Alignment(-0.1, -0.2),
                          radius: 1.1,
                          colors: [event.tint, Colors.black],
                        ),
                      ),
                      child: Icon(
                        event.icon,
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.name,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            event.date,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AdStatusPill(
                      status: event.status,
                      label: event.status == AdStatus.complete
                          ? 'Done'
                          : 'Editing',
                    ),
                    const SizedBox(width: 4),
                    AnimatedRotation(
                      turns: expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 240),
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
                        size: 18,
                      ),
                    ),
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOut,
                  child: !expanded
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: Row(
                            children: [
                              Expanded(
                                child: _ghostButton(
                                  context,
                                  'View proofs',
                                  icon: Icons.collections_outlined,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _outlineButton(
                                  context,
                                  'Notes',
                                  icon: Icons.chat_bubble_outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _ghostButton(
    BuildContext context,
    String label, {
    required IconData icon,
  }) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: Theme.of(context).colorScheme.primary),
          SizedBox(width: 6),
          Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.65,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _outlineButton(
    BuildContext context,
    String label, {
    required IconData icon,
  }) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: Theme.of(context).colorScheme.onSurface),
          SizedBox(width: 6),
          Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.65,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Quick actions ────────────────────────────────────────────────────────────

class _QuickActionsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _QuickTile(
              icon: Icons.collections_outlined,
              color: AppColors.tileBlue,
              label: 'Gallery',
              sub: '48 proofs',
              onTap: () => context.go(RouteNames.gallery),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _QuickTile(
              icon: Icons.credit_card_outlined,
              color: AppColors.tileGreen,
              label: 'Balance',
              sub: '24,250 ETB',
              onTap: () {},
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _QuickTile(
              icon: Icons.add,
              color: AppColors.tileOrange,
              label: 'Add-ons',
              sub: '3 saved',
              onTap: () => context.push(RouteNames.addOn),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String sub;
  final VoidCallback onTap;

  const _QuickTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.sub,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AdCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AdIconTile(icon: icon, color: color, size: 32, radius: 8),
          const SizedBox(height: 10),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            sub,
            style: GoogleFonts.inter(
              fontSize: 10,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
