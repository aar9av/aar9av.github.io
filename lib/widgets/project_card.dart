import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/url_launcher_utils.dart';
import '../models/project_model.dart';
import 'primary_button.dart';
import 'project_mockups.dart';
import 'technology_badge.dart';

/// Reusable featured project card with interactive hover state, custom mockup
/// or image asset fallback, tech badges, and case study navigation.
class ProjectCard extends StatefulWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.onOpenDetails,
  });

  final ProjectModel project;
  final VoidCallback onOpenDetails;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final project = widget.project;

    return MouseRegion(
      cursor: !project.isPlaceholder
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: !project.isPlaceholder ? widget.onOpenDetails : null,
        child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: colors.cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _hovered
                ? colors.accent.withOpacity(0.65)
                : colors.border,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category badge + subtle arrow
            Row(
              children: [
                Expanded(
                  child: Text(
                    project.category.toUpperCase(),
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.accentSoft,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
                if (!project.isPlaceholder)
                  Icon(
                    Icons.north_east_rounded,
                    size: 18,
                    color: _hovered ? colors.accentSoft : colors.textMuted,
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Title
            Text(
              project.title,
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),

            // Visual Mockup or interactive screenshot carousel with graceful fallback
            ProjectMediaPreview(
              project: project,
              compact: true,
            ),

            const SizedBox(height: 18),

            // Description
            Text(
              project.description,
              style: textTheme.bodyMedium,
            ),

            if (project.features.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                'KEY CAPABILITIES',
                style: textTheme.labelSmall?.copyWith(
                  color: colors.textMuted,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: project.features
                    .take(4)
                    .map(
                      (feature) => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            size: 14,
                            color: colors.accentSoft,
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              feature,
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ],

            const SizedBox(height: 18),

            // Tech stack pills
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: project.techStack
                  .map((tech) => TechnologyBadge(label: tech, compact: true))
                  .toList(),
            ),

            if (!project.isPlaceholder) ...[
              const SizedBox(height: 20),
              Divider(color: colors.borderSubtle),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  PortfolioButton(
                    label: 'View Case Study',
                    icon: Icons.article_outlined,
                    compact: true,
                    onPressed: widget.onOpenDetails,
                  ),
                  if (project.githubUrl != null)
                    PortfolioButton(
                      label: 'GitHub',
                      icon: Icons.code_rounded,
                      variant: PortfolioButtonVariant.secondary,
                      compact: true,
                      onPressed: () => UrlLauncherUtils.openExternalUrl(
                        context,
                        project.githubUrl!,
                      ),
                    ),
                  if (project.liveDemoUrl != null)
                    PortfolioButton(
                      label: 'Live Demo',
                      icon: Icons.open_in_new_rounded,
                      variant: PortfolioButtonVariant.secondary,
                      compact: true,
                      onPressed: () => UrlLauncherUtils.openExternalUrl(
                        context,
                        project.liveDemoUrl!,
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
      ),
    );
  }
}
