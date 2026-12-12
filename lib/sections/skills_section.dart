import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../data/portfolio_data.dart';
import '../models/skill_model.dart';
import '../widgets/animated_section.dart';
import '../widgets/section_header.dart';
import '../widgets/technology_badge.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;

    return ResponsiveSectionContainer(
      backgroundColor: colors.secondaryBg.withOpacity(0.55),
      borderTop: true,
      borderBottom: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AnimatedSection(
            child: SectionHeader(
              eyebrow: 'Technical Expertise',
              title: PortfolioData.skillsHeading,
              subtitle: PortfolioData.skillsSubheading,
            ),
          ),
          const SizedBox(height: 36),
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final columns = w >= 980 ? 3 : (w >= 620 ? 2 : 1);
              const spacing = 18.0;
              final cardWidth =
                  (w - (spacing * (columns - 1))) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (int i = 0;
                      i < PortfolioData.skillCategories.length;
                      i++)
                    SizedBox(
                      width: cardWidth,
                      child: AnimatedSection(
                        delay: Duration(milliseconds: 60 * i),
                        child: _SkillCategoryCard(
                          category: PortfolioData.skillCategories[i],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCategoryCard extends StatefulWidget {
  const _SkillCategoryCard({required this.category});

  final SkillCategoryModel category;

  @override
  State<_SkillCategoryCard> createState() => _SkillCategoryCardState();
}

class _SkillCategoryCardState extends State<_SkillCategoryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: _hovered ? colors.cardHoverBg : colors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? colors.accent.withOpacity(0.5)
                : colors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: colors.accent.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    widget.category.icon,
                    size: 20,
                    color: colors.accentSoft,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.category.title,
                    style: textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              widget.category.subtitle,
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.category.skills
                  .map((skill) => TechnologyBadge(label: skill, compact: true))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
