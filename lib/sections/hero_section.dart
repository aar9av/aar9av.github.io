import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../core/utils/url_launcher_utils.dart';
import '../data/portfolio_data.dart';
import '../widgets/animated_section.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_links.dart';
import '../widgets/technology_badge.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onExploreWork,
  });

  final VoidCallback onExploreWork;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = ResponsiveUtils.isMobile(context);

    return ResponsiveSectionContainer(
      verticalPadding: isMobile ? 48 : 88,
      child: AnimatedSection(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting label
              Text(
                PortfolioData.heroIntroLabel,
                style: textTheme.titleMedium?.copyWith(
                  color: colors.accentSoft,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 14),

              // Primary Name Headline
              Text(
                PortfolioData.heroHeadline,
                style: isMobile
                    ? textTheme.displaySmall?.copyWith(fontSize: 38)
                    : textTheme.displayLarge?.copyWith(fontSize: 64),
              ),
              const SizedBox(height: 8),

              // Role Subtitle
              Text(
                PortfolioData.heroSubtitle,
                style: isMobile
                    ? textTheme.headlineMedium?.copyWith(
                        fontSize: 26,
                        color: colors.textSecondary,
                        fontWeight: FontWeight.w700,
                      )
                    : textTheme.displayMedium?.copyWith(
                        fontSize: 48,
                        color: colors.textSecondary,
                      ),
              ),
              const SizedBox(height: 22),

              // Introduction Description
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Text(
                  PortfolioData.heroDescription,
                  style: textTheme.bodyLarge?.copyWith(
                    fontSize: isMobile ? 16 : 18.5,
                  ),
                ),
              ),
              const SizedBox(height: 26),

              // Technology Highlights
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: PortfolioData.heroTechHighlights
                    .map((tech) => TechnologyBadge(label: tech))
                    .toList(),
              ),
              const SizedBox(height: 32),

              // Primary & Secondary CTAs
              if (isMobile)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    PortfolioButton(
                      label: 'Explore My Work',
                      icon: Icons.arrow_downward_rounded,
                      expand: true,
                      onPressed: onExploreWork,
                    ),
                    const SizedBox(height: 12),
                    PortfolioButton(
                      label: 'Download Resume',
                      icon: Icons.download_rounded,
                      variant: PortfolioButtonVariant.secondary,
                      expand: true,
                      onPressed: () =>
                          UrlLauncherUtils.downloadResume(context),
                    ),
                  ],
                )
              else
                Wrap(
                  spacing: 14,
                  runSpacing: 12,
                  children: [
                    PortfolioButton(
                      label: 'Explore My Work',
                      icon: Icons.arrow_downward_rounded,
                      onPressed: onExploreWork,
                    ),
                    PortfolioButton(
                      label: 'Download Resume',
                      icon: Icons.download_rounded,
                      variant: PortfolioButtonVariant.secondary,
                      onPressed: () =>
                          UrlLauncherUtils.downloadResume(context),
                    ),
                  ],
                ),
              const SizedBox(height: 28),

              // Social links row
              const SocialLinks(showLabels: true),
            ],
          ),
        ),
      ),
    );
  }
}
