import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/status_badge.dart';

class DocumentsVaultPage extends StatefulWidget {
  const DocumentsVaultPage({super.key});

  @override
  State<DocumentsVaultPage> createState() => _DocumentsVaultPageState();
}

class _DocumentsVaultPageState extends State<DocumentsVaultPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Documents'),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Contracts'),
            Tab(text: 'Receipts'),
            Tab(text: 'Licenses'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _DocumentsList(),
          _DocumentsList(filter: 'Contracts'),
          _DocumentsList(filter: 'Receipts'),
          _DocumentsList(filter: 'Licenses'),
        ],
      ),
    );
  }
}

class _DocumentsList extends StatelessWidget {
  final String? filter;

  const _DocumentsList({this.filter});

  static const _docs = [
    (
      project: 'AD Pictures - Campaign A',
      name: 'Production Agreement.pdf',
      badge: BadgeType.signed,
      icon: Icons.description_outlined,
    ),
    (
      project: 'AD Pictures - Campaign A',
      name: 'Equipment Rental.pdf',
      badge: BadgeType.paid,
      icon: Icons.receipt_outlined,
    ),
    (
      project: 'Brand Refresh 2024',
      name: 'Music Usage License.pdf',
      badge: BadgeType.pending,
      icon: Icons.assignment_outlined,
    ),
    (
      project: 'Brand Refresh 2024',
      name: 'Contractor NDA.pdf',
      badge: BadgeType.signed,
      icon: Icons.policy_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Group by project
    final projects = _docs.map((d) => d.project).toSet().toList();

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        ...projects.map((project) {
          final docs = _docs.where((d) => d.project == project).toList();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Text(
                  'Project: $project',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: List.generate(docs.length, (i) {
                    final doc = docs[i];
                    return Column(
                      children: [
                        ListTile(
                          leading: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.primaryContainer20,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              doc.icon,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                          title: Text(
                            doc.name,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: StatusBadge(type: doc.badge),
                          onTap: () {},
                        ),
                        if (i < docs.length - 1)
                          const Divider(height: 1, indent: 56),
                      ],
                    );
                  }),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          );
        }),
      ],
    );
  }
}
