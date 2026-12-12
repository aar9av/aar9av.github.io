import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../data/portfolio_data.dart';
import '../models/note_model.dart';
import '../widgets/animated_section.dart';
import '../widgets/section_header.dart';
import '../widgets/technology_badge.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveUtils.isDesktopOrLarger(context);

    return ResponsiveSectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AnimatedSection(
            child: SectionHeader(
              eyebrow: 'About & Education',
              title: PortfolioData.aboutHeading,
            ),
          ),
          const SizedBox(height: 36),
          if (isDesktop)
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: _AboutNarrative()),
                SizedBox(width: 44),
                Expanded(flex: 5, child: _JourneyTimeline()),
              ],
            )
          else
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _AboutNarrative(),
                SizedBox(height: 36),
                _JourneyTimeline(),
              ],
            ),
        ],
      ),
    );
  }
}

class _AboutNarrative extends StatelessWidget {
  const _AboutNarrative();

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return AnimatedSection(
      delay: const Duration(milliseconds: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final paragraph in PortfolioData.aboutParagraphs) ...[
            Text(paragraph, style: textTheme.bodyLarge),
            const SizedBox(height: 16),
          ],
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colors.cardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.tune_rounded,
                      size: 18,
                      color: colors.accentSoft,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'CORE ENGINEERING INTERESTS',
                        style: textTheme.labelSmall?.copyWith(
                          color: colors.accentSoft,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: PortfolioData.engineeringInterests
                      .map((interest) => TechnologyBadge(label: interest))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _JourneyTimeline extends StatelessWidget {
  const _JourneyTimeline();

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return AnimatedSection(
      delay: const Duration(milliseconds: 160),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: colors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CAREER & ACADEMIC TIMELINE',
              style: textTheme.labelSmall?.copyWith(
                color: colors.textMuted,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 22),
            for (int i = 0;
                i < PortfolioData.journeyTimeline.length;
                i++) ...[
              _TimelineStepCard(
                milestone: PortfolioData.journeyTimeline[i],
                isLast: i == PortfolioData.journeyTimeline.length - 1,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TimelineStepCard extends StatelessWidget {
  const _TimelineStepCard({
    required this.milestone,
    required this.isLast,
  });

  final JourneyMilestone milestone;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      children: [
        if (!isLast)
          Positioned(
            left: 6,
            top: 18,
            bottom: 0,
            child: Container(
              width: 2,
              color: colors.border,
            ),
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: milestone.isCurrent ? colors.accent : colors.cardBg,
                  border: Border.all(
                    color: milestone.isCurrent
                        ? colors.accentSoft
                        : colors.textMuted,
                    width: 2.5,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: milestone.isCurrent
                            ? colors.accent.withOpacity(0.14)
                            : colors.secondaryBg,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: milestone.isCurrent
                              ? colors.accent.withOpacity(0.4)
                              : colors.border,
                        ),
                      ),
                      child: Text(
                        milestone.period,
                        style: textTheme.labelSmall?.copyWith(
                          color: milestone.isCurrent
                              ? colors.accentSoft
                              : colors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(milestone.title, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      milestone.organization,
                      style: textTheme.titleSmall?.copyWith(
                        color: colors.accentSoft,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(milestone.description, style: textTheme.bodySmall),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
