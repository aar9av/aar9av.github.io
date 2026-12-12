import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../core/utils/url_launcher_utils.dart';
import '../models/project_model.dart';
import '../widgets/grid_background.dart';
import '../widgets/primary_button.dart';
import '../widgets/project_mockups.dart';
import '../widgets/technology_badge.dart';

/// Dedicated case-study page for a featured project.
class ProjectDetailPage extends StatelessWidget {
  const ProjectDetailPage({
    super.key,
    required this.project,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final ProjectModel project;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final hPad = ResponsiveUtils.horizontalPadding(context);
    final isMobile = ResponsiveUtils.isMobile(context);

    return Scaffold(
      body: EngineeringGridBackground(
        child: Column(
          children: [
            // Sticky top bar
            Container(
              height: AppConstants.navBarHeight,
              decoration: BoxDecoration(
                color: colors.navGlassBg,
                border: Border(bottom: BorderSide(color: colors.border)),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: AppConstants.maxContentWidth + (hPad * 2),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: Row(
                      children: [
                        PortfolioButton(
                          label: 'Back to Portfolio',
                          icon: Icons.arrow_back_rounded,
                          variant: PortfolioButtonVariant.secondary,
                          compact: true,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: isDarkMode
                              ? 'Switch to light theme'
                              : 'Switch to dark theme',
                          onPressed: onToggleTheme,
                          style: IconButton.styleFrom(
                            backgroundColor: colors.cardBg,
                            side: BorderSide(color: colors.border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          icon: Icon(
                            isDarkMode
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,
                            size: 18,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Case study body
            Expanded(
              child: SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: AppConstants.maxContentWidth + (hPad * 2),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: hPad,
                        vertical: isMobile ? 32 : 52,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            project.category.toUpperCase(),
                            style: textTheme.labelSmall?.copyWith(
                              color: colors.accentSoft,
                              letterSpacing: 1.3,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            project.title,
                            style: isMobile
                                ? textTheme.displaySmall
                                : textTheme.displayMedium,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            project.subtitle,
                            style: textTheme.titleLarge?.copyWith(
                              color: colors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // External links when configured
                          if (project.githubUrl != null ||
                              project.liveDemoUrl != null) ...[
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                if (project.githubUrl != null)
                                  PortfolioButton(
                                    label: 'View Source on GitHub',
                                    icon: Icons.code_rounded,
                                    onPressed: () =>
                                        UrlLauncherUtils.openExternalUrl(
                                      context,
                                      project.githubUrl!,
                                    ),
                                  ),
                                if (project.liveDemoUrl != null)
                                  PortfolioButton(
                                    label: 'Open Live Demo',
                                    icon: Icons.open_in_new_rounded,
                                    variant: PortfolioButtonVariant.secondary,
                                    onPressed: () =>
                                        UrlLauncherUtils.openExternalUrl(
                                      context,
                                      project.liveDemoUrl!,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 28),
                          ],

                          // Visual mockup or zoomable screenshot showcase
                          ProjectMediaPreview(
                            project: project,
                            enableImageZoom: true,
                          ),
                          const SizedBox(height: 32),

                          // Overview & Architecture
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final twoCols = constraints.maxWidth >= 780;
                              final overviewCard = _DetailSectionCard(
                                title: 'Overview',
                                icon: Icons.description_outlined,
                                child: Text(
                                  project.description,
                                  style: textTheme.bodyLarge,
                                ),
                              );
                              final architectureCard = _DetailSectionCard(
                                title: 'Architecture & Data Flow',
                                icon: Icons.account_tree_outlined,
                                child: Text(
                                  project.architectureSummary,
                                  style: textTheme.bodyLarge,
                                ),
                              );

                              if (!twoCols) {
                                return Column(
                                  children: [
                                    overviewCard,
                                    const SizedBox(height: 20),
                                    architectureCard,
                                  ],
                                );
                              }

                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: overviewCard),
                                  const SizedBox(width: 20),
                                  Expanded(child: architectureCard),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 20),

                          // Features & Engineering Highlights
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final twoCols = constraints.maxWidth >= 780;
                              final featuresCard = _DetailSectionCard(
                                title: 'Key Features',
                                icon: Icons.checklist_rounded,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    for (final f in project.features) ...[
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 3),
                                            child: Icon(
                                              Icons
                                                  .check_circle_outline_rounded,
                                              size: 16,
                                              color: colors.accentSoft,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              f,
                                              style: textTheme.bodyMedium
                                                  ?.copyWith(
                                                color: colors.textPrimary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                  ],
                                ),
                              );

                              final highlightsCard = _DetailSectionCard(
                                title: 'Engineering Highlights',
                                icon: Icons.engineering_outlined,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    for (final h
                                        in project.engineeringHighlights) ...[
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 7),
                                            child: Container(
                                              width: 6,
                                              height: 6,
                                              decoration: BoxDecoration(
                                                color: colors.accentSoft,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              h,
                                              style: textTheme.bodyMedium,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                  ],
                                ),
                              );

                              if (!twoCols) {
                                return Column(
                                  children: [
                                    featuresCard,
                                    const SizedBox(height: 20),
                                    highlightsCard,
                                  ],
                                );
                              }

                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: featuresCard),
                                  const SizedBox(width: 20),
                                  Expanded(child: highlightsCard),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 20),

                          // Technology Stack
                          _DetailSectionCard(
                            title: 'Technology Stack',
                            icon: Icons.layers_outlined,
                            child: Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: project.techStack
                                  .map((t) => TechnologyBadge(label: t))
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailSectionCard extends StatelessWidget {
  const _DetailSectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: colors.accentSoft),
              const SizedBox(width: 8),
              Text(title, style: textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
