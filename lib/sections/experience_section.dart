import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../data/experience_data.dart';
import '../models/experience_model.dart';
import '../widgets/animated_section.dart';
import '../widgets/section_header.dart';
import '../widgets/technology_badge.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    const exp = ExperienceData.fisGlobal;

    return ResponsiveSectionContainer(
      backgroundColor: colors.secondaryBg.withOpacity(0.55),
      borderTop: true,
      borderBottom: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AnimatedSection(
            child: SectionHeader(
              eyebrow: 'Professional Experience',
              title: ExperienceData.sectionHeading,
            ),
          ),
          const SizedBox(height: 36),
          const AnimatedSection(
            delay: Duration(milliseconds: 90),
            child: _ExperienceHeaderCard(experience: exp),
          ),
          const SizedBox(height: 22),
          AnimatedSection(
            delay: const Duration(milliseconds: 140),
            child: _PerformanceHighlightBanner(
              highlight: exp.performanceHighlight,
            ),
          ),
          const SizedBox(height: 22),
          AnimatedSection(
            delay: const Duration(milliseconds: 180),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final twoColumns = constraints.maxWidth >= 700;
                if (!twoColumns) {
                  return Column(
                    children: [
                      for (int i = 0; i < exp.contributions.length; i++) ...[
                        _ContributionCard(item: exp.contributions[i]),
                        if (i < exp.contributions.length - 1)
                          const SizedBox(height: 16),
                      ],
                    ],
                  );
                }

                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _ContributionCard(
                            item: exp.contributions[0],
                            minHeight: 210,
                          ),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: _ContributionCard(
                            item: exp.contributions[1],
                            minHeight: 210,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _ContributionCard(
                            item: exp.contributions[2],
                            minHeight: 210,
                          ),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: _ContributionCard(
                            item: exp.contributions[3],
                            minHeight: 210,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperienceHeaderCard extends StatelessWidget {
  const _ExperienceHeaderCard({required this.experience});

  final ExperienceModel experience;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = ResponsiveUtils.isMobile(context);

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      decoration: BoxDecoration(
        color: colors.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final roleHeader = Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.accent.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colors.accent.withOpacity(0.4),
                      ),
                    ),
                    child: Text(
                      'FIS',
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.accentSoft,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(experience.role, style: textTheme.headlineMedium),
                        const SizedBox(height: 2),
                        Text(
                          '${experience.company} · ${experience.location}',
                          style: textTheme.titleSmall?.copyWith(
                            color: colors.accentSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );

              final durationPill = Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: colors.secondaryBg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: colors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: colors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        experience.duration,
                        style: textTheme.labelMedium?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              );

              if (constraints.maxWidth < 560) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    roleHeader,
                    const SizedBox(height: 12),
                    durationPill,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: roleHeader),
                  const SizedBox(width: 16),
                  durationPill,
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          Text(experience.summary, style: textTheme.bodyLarge),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: experience.techStack
                .map((tech) => TechnologyBadge(label: tech, compact: true))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _PerformanceHighlightBanner extends StatelessWidget {
  const _PerformanceHighlightBanner({required this.highlight});

  final PerformanceHighlight highlight;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = ResponsiveUtils.isDesktopOrLarger(context);

    final metricBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PERFORMANCE OPTIMIZATION HIGHLIGHT',
          style: textTheme.labelSmall?.copyWith(
            color: colors.accentSoft,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          highlight.metricLabel,
          style: textTheme.displayMedium?.copyWith(
            color: colors.textPrimary,
            letterSpacing: -1.0,
          ),
        ),
        const SizedBox(height: 8),
        Text(highlight.caption, style: textTheme.bodyMedium),
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            _ComplexityChip(
              label: 'Before: ${highlight.beforeComplexity}',
              isOptimized: false,
            ),
            _ComplexityChip(
              label: 'After: ${highlight.afterComplexity}',
              isOptimized: true,
            ),
          ],
        ),
      ],
    );

    final curveGraphic = Container(
      height: 120,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.primaryBg.withOpacity(0.7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.border),
      ),
      child: CustomPaint(
        painter: _ComplexityCurvePainter(
          quadraticColor: colors.textMuted,
          linearColor: colors.accentSoft,
          gridColor: colors.borderSubtle,
        ),
        child: Align(
          alignment: Alignment.topLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'O(n²)  vs  O(n)',
                style: textTheme.labelSmall?.copyWith(
                  color: colors.accentSoft,
                ),
              ),
              Text(
                'Query scaling',
                style: textTheme.bodySmall?.copyWith(fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            colors.accent.withOpacity(0.14),
            colors.cardBg,
          ],
        ),
        border: Border.all(
          color: colors.accent.withOpacity(0.45),
        ),
      ),
      child: isDesktop
          ? Row(
              children: [
                Expanded(flex: 7, child: metricBlock),
                const SizedBox(width: 28),
                Expanded(flex: 4, child: curveGraphic),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                metricBlock,
                const SizedBox(height: 18),
                curveGraphic,
              ],
            ),
    );
  }
}

class _ComplexityChip extends StatelessWidget {
  const _ComplexityChip({
    required this.label,
    required this.isOptimized,
  });

  final String label;
  final bool isOptimized;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isOptimized
            ? colors.accent.withOpacity(0.14)
            : colors.secondaryBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isOptimized
              ? colors.accent.withOpacity(0.45)
              : colors.border,
        ),
      ),
      child: Text(
        label,
        style: textTheme.labelMedium?.copyWith(
          color: isOptimized ? colors.accentSoft : colors.textSecondary,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _ComplexityCurvePainter extends CustomPainter {
  const _ComplexityCurvePainter({
    required this.quadraticColor,
    required this.linearColor,
    required this.gridColor,
  });

  final Color quadraticColor;
  final Color linearColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    final axisPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(0, size.height),
      Offset(size.width, size.height),
      axisPaint,
    );

    // Quadratic O(n^2) curve
    final quadPath = Path()..moveTo(0, size.height - 4);
    for (double t = 0; t <= 1.0; t += 0.05) {
      final x = t * size.width;
      final y = size.height - 4 - (t * t * (size.height - 14));
      quadPath.lineTo(x, y);
    }
    canvas.drawPath(
      quadPath,
      Paint()
        ..color = quadraticColor.withOpacity(0.65)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke,
    );

    // Linear O(n) curve
    final linearPath = Path()
      ..moveTo(0, size.height - 4)
      ..lineTo(size.width, size.height * 0.56);
    canvas.drawPath(
      linearPath,
      Paint()
        ..color = linearColor
        ..strokeWidth = 2.6
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _ComplexityCurvePainter oldDelegate) {
    return oldDelegate.linearColor != linearColor ||
        oldDelegate.quadraticColor != quadraticColor;
  }
}

class _ContributionCard extends StatefulWidget {
  const _ContributionCard({
    required this.item,
    this.minHeight,
  });

  final ContributionItem item;
  final double? minHeight;

  @override
  State<_ContributionCard> createState() => _ContributionCardState();
}

class _ContributionCardState extends State<_ContributionCard> {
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
        constraints: widget.minHeight != null
            ? BoxConstraints(minHeight: widget.minHeight!)
            : null,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: _hovered ? colors.cardHoverBg : colors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? colors.accent.withOpacity(0.55)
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
                    widget.item.icon,
                    size: 20,
                    color: colors.accentSoft,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.item.tag.toUpperCase(),
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(widget.item.title, style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(widget.item.description, style: textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
