import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../data/portfolio_data.dart';
import '../widgets/animated_section.dart';
import '../widgets/section_header.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = ResponsiveUtils.isMobile(context);

    return ResponsiveSectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AnimatedSection(
            child: SectionHeader(
              eyebrow: 'Education',
              title: PortfolioData.educationHeading,
            ),
          ),
          const SizedBox(height: 32),
          AnimatedSection(
            delay: const Duration(milliseconds: 90),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(isMobile ? 22 : 28),
              decoration: BoxDecoration(
                color: colors.cardBg,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: colors.border),
              ),
              child: isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _InstitutionBadge(colors: colors),
                        const SizedBox(height: 16),
                        Text(
                          PortfolioData.institutionName,
                          style: textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          PortfolioData.degreeName,
                          style: textTheme.titleMedium?.copyWith(
                            color: colors.accentSoft,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          children: [
                            _EducationMetricPill(
                              label: 'Duration',
                              value: PortfolioData.educationPeriod,
                            ),
                            _EducationMetricPill(
                              label: 'CGPA',
                              value: PortfolioData.educationCgpa,
                            ),
                          ],
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _InstitutionBadge(colors: colors),
                        const SizedBox(width: 22),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                PortfolioData.institutionName,
                                style: textTheme.headlineMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                PortfolioData.degreeName,
                                style: textTheme.titleMedium?.copyWith(
                                  color: colors.accentSoft,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        const Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          children: [
                            _EducationMetricPill(
                              label: 'Duration',
                              value: PortfolioData.educationPeriod,
                            ),
                            _EducationMetricPill(
                              label: 'CGPA',
                              value: PortfolioData.educationCgpa,
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InstitutionBadge extends StatelessWidget {
  const _InstitutionBadge({required this.colors});

  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: colors.accent.withOpacity(0.14),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.accent.withOpacity(0.4)),
      ),
      child: Icon(
        Icons.school_rounded,
        size: 28,
        color: colors.accentSoft,
      ),
    );
  }
}

class _EducationMetricPill extends StatelessWidget {
  const _EducationMetricPill({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: colors.secondaryBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colors.textMuted,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
