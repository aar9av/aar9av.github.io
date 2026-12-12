import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../data/projects_data.dart';
import '../models/project_model.dart';
import '../widgets/animated_section.dart';
import '../widgets/project_card.dart';
import '../widgets/section_header.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({
    super.key,
    required this.onSelectProject,
  });

  final ValueChanged<ProjectModel> onSelectProject;

  @override
  Widget build(BuildContext context) {
    final primaryProjects =
        ProjectsData.projects.where((p) => !p.isPlaceholder).toList();
    final placeholderProjects =
        ProjectsData.projects.where((p) => p.isPlaceholder).toList();

    return ResponsiveSectionContainerHelper(
      backgroundColor: Colors.transparent,
      showBorders: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AnimatedSection(
            child: SectionHeader(
              eyebrow: 'Featured Projects',
              title: ProjectsData.sectionHeading,
              subtitle: ProjectsData.sectionSubheading,
            ),
          ),
          const SizedBox(height: 36),
          LayoutBuilder(
            builder: (context, constraints) {
              final twoColumns = constraints.maxWidth >= 900;
              if (!twoColumns) {
                return Column(
                  children: [
                    for (int i = 0; i < ProjectsData.projects.length; i++) ...[
                      AnimatedSection(
                        delay: Duration(milliseconds: 90 * (i + 1)),
                        child: ProjectCard(
                          project: ProjectsData.projects[i],
                          onOpenDetails: () =>
                              onSelectProject(ProjectsData.projects[i]),
                        ),
                      ),
                      if (i < ProjectsData.projects.length - 1)
                        const SizedBox(height: 20),
                    ],
                  ],
                );
              }

              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (int i = 0; i < primaryProjects.length; i++) ...[
                        Expanded(
                          child: AnimatedSection(
                            delay: Duration(milliseconds: 90 * (i + 1)),
                            child: ProjectCard(
                              project: primaryProjects[i],
                              onOpenDetails: () =>
                                  onSelectProject(primaryProjects[i]),
                            ),
                          ),
                        ),
                        if (i < primaryProjects.length - 1)
                          const SizedBox(width: 22),
                      ],
                    ],
                  ),
                  if (placeholderProjects.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    for (final placeholder in placeholderProjects)
                      AnimatedSection(
                        delay: const Duration(milliseconds: 240),
                        child: ProjectCard(
                          project: placeholder,
                          onOpenDetails: () {},
                        ),
                      ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Wrapper keeping ResponsiveSectionContainer accessible cleanly while passing
/// borderTop & borderBottom.
class ResponsiveSectionContainerHelper extends StatelessWidget {
  const ResponsiveSectionContainerHelper({
    super.key,
    required this.backgroundColor,
    required this.child,
    this.showBorders = true,
  });

  final Color backgroundColor;
  final Widget child;
  final bool showBorders;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final width = MediaQuery.sizeOf(context).width;
    final hPad = width < 680
        ? 20.0
        : (width < 1024 ? 36.0 : (width < 1360 ? 48.0 : 64.0));
    final vPad = width < 680 ? 56.0 : (width < 1024 ? 76.0 : 96.0);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: showBorders
            ? Border(
                top: BorderSide(color: colors.border),
                bottom: BorderSide(color: colors.border),
              )
            : null,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1180 + (hPad * 2)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
            child: child,
          ),
        ),
      ),
    );
  }
}
