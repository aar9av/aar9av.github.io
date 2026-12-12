import 'dart:async';

import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../core/utils/url_launcher_utils.dart';
import '../data/portfolio_data.dart';
import '../models/achievement_model.dart';
import '../widgets/animated_section.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_header.dart';

class AchievementsSection extends StatelessWidget {
  const AchievementsSection({super.key});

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
              eyebrow: 'Achievements',
              title: PortfolioData.achievementsHeading,
            ),
          ),
          const SizedBox(height: 36),

          // Smart India Hackathon Spotlight (carousel + story + links + team)
          const AnimatedSection(
            delay: Duration(milliseconds: 80),
            child: _HackathonSpotlightCard(
              showcase: PortfolioData.sihShowcase,
            ),
          ),
          const SizedBox(height: 22),

          // Competitive Programming & DSA Cards with Coding Profile links
          LayoutBuilder(
            builder: (context, constraints) {
              final twoCols = constraints.maxWidth >= 700;
              if (!twoCols) {
                return Column(
                  children: [
                    for (int i = 0;
                        i < PortfolioData.achievements.length;
                        i++) ...[
                      AnimatedSection(
                        delay: Duration(milliseconds: 120 + (60 * i)),
                        child: _AchievementCard(
                          achievement: PortfolioData.achievements[i],
                        ),
                      ),
                      if (i < PortfolioData.achievements.length - 1)
                        const SizedBox(height: 18),
                    ],
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (int i = 0;
                      i < PortfolioData.achievements.length;
                      i++) ...[
                    Expanded(
                      child: AnimatedSection(
                        delay: Duration(milliseconds: 120 + (60 * i)),
                        child: _AchievementCard(
                          achievement: PortfolioData.achievements[i],
                        ),
                      ),
                    ),
                    if (i < PortfolioData.achievements.length - 1)
                      const SizedBox(width: 18),
                  ],
                ],
              );
            },
          ),

          /*
          // Certifications section temporarily hidden.
          const SizedBox(height: 34),
          AnimatedSection(
            delay: const Duration(milliseconds: 180),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MICROSOFT AZURE CERTIFICATIONS',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.accentSoft,
                        letterSpacing: 1.2,
                      ),
                ),
                const SizedBox(height: 14),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final twoCols = constraints.maxWidth >= 640;
                    if (!twoCols) {
                      return Column(
                        children: [
                          for (int i = 0;
                              i < PortfolioData.certifications.length;
                              i++) ...[
                            _CertificationCard(
                              certification: PortfolioData.certifications[i],
                            ),
                            if (i < PortfolioData.certifications.length - 1)
                              const SizedBox(height: 14),
                          ],
                        ],
                      );
                    }
                    return Row(
                      children: [
                        for (int i = 0;
                            i < PortfolioData.certifications.length;
                            i++) ...[
                          Expanded(
                            child: _CertificationCard(
                              certification: PortfolioData.certifications[i],
                            ),
                          ),
                          if (i < PortfolioData.certifications.length - 1)
                            const SizedBox(width: 18),
                        ],
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          */
        ],
      ),
    );
  }
}

class _HackathonSpotlightCard extends StatefulWidget {
  const _HackathonSpotlightCard({required this.showcase});

  final HackathonShowcaseModel showcase;

  @override
  State<_HackathonSpotlightCard> createState() =>
      _HackathonSpotlightCardState();
}

class _HackathonSpotlightCardState extends State<_HackathonSpotlightCard> {
  late final PageController _pageController;
  Timer? _autoPlayTimer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || ResponsiveUtils.prefersReducedMotion(context)) return;
      _autoPlayTimer = Timer.periodic(const Duration(seconds: 4), (_) {
        if (!mounted || !_pageController.hasClients) return;
        final next = (_currentPage + 1) % widget.showcase.imageAssets.length;
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 480),
          curve: Curves.easeOutCubic,
        );
      });
    });
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = ResponsiveUtils.isMobile(context);
    final isDesktop = ResponsiveUtils.isDesktopOrLarger(context);
    final item = widget.showcase;

    final carousel = Column(
      children: [
        AspectRatio(
          aspectRatio: 16 / 10,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              fit: StackFit.expand,
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: item.imageAssets.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    return Image.asset(
                      item.imageAssets[index],
                      fit: BoxFit.cover,
                      semanticLabel:
                          'Smart India Hackathon 2023 photo ${index + 1}',
                      errorBuilder: (_, __, ___) => Container(
                        color: colors.secondaryBg,
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.emoji_events_rounded,
                              size: 36,
                              color: colors.accentSoft,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'SIH Grand Finale (${index + 1}/${item.imageAssets.length})',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  left: 10,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _CarouselArrowButton(
                      icon: Icons.chevron_left_rounded,
                      tooltip: 'Previous photo',
                      onTap: () {
                        final prev = (_currentPage - 1 + item.imageAssets.length) %
                            item.imageAssets.length;
                        _goToPage(prev);
                      },
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _CarouselArrowButton(
                      icon: Icons.chevron_right_rounded,
                      tooltip: 'Next photo',
                      onTap: () {
                        final next =
                            (_currentPage + 1) % item.imageAssets.length;
                        _goToPage(next);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < item.imageAssets.length; i++)
              GestureDetector(
                onTap: () => _goToPage(i),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == i ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == i
                          ? colors.accent
                          : colors.border,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: colors.accent.withOpacity(0.14),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: colors.accent.withOpacity(0.4),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.emoji_events_rounded,
                    size: 13,
                    color: colors.accentSoft,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    item.badgeLabel,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.accentSoft,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              item.ministry.toUpperCase(),
              style: textTheme.labelSmall?.copyWith(
                color: colors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          '${item.title} — ${item.projectName}',
          style: isMobile ? textTheme.headlineMedium : textTheme.headlineLarge,
        ),
        const SizedBox(height: 14),
        for (final paragraph in item.paragraphs) ...[
          Text(paragraph, style: textTheme.bodyMedium),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 4),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            PortfolioButton(
              label: 'SIH Official Website',
              icon: Icons.open_in_new_rounded,
              variant: PortfolioButtonVariant.secondary,
              compact: true,
              onPressed: () => UrlLauncherUtils.openExternalUrl(
                context,
                item.officialWebsiteUrl,
              ),
            ),
            PortfolioButton(
              label: 'Presentation (PPT)',
              icon: Icons.slideshow_rounded,
              variant: PortfolioButtonVariant.secondary,
              compact: true,
              onPressed: () => UrlLauncherUtils.openExternalUrl(
                context,
                item.presentationUrl,
              ),
            ),
            PortfolioButton(
              label: 'SIH Certificate',
              icon: Icons.workspace_premium_outlined,
              compact: true,
              onPressed: () => UrlLauncherUtils.openExternalUrl(
                context,
                item.certificateUrl,
              ),
            ),
          ],
        ),
      ],
    );

    final teamBlock = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.secondaryBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TEAM & MENTORS (LINKEDIN)',
            style: textTheme.labelSmall?.copyWith(
              color: colors.accentSoft,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final mentor in item.mentors)
                _PersonChip(person: mentor, isMentor: true),
              for (final member in item.teamMembers)
                _PersonChip(person: member, isMentor: false),
            ],
          ),
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.all(isMobile ? 18 : 26),
      decoration: BoxDecoration(
        color: colors.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: carousel),
                const SizedBox(width: 28),
                Expanded(flex: 6, child: details),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                carousel,
                const SizedBox(height: 22),
                details,
              ],
            ),
          const SizedBox(height: 22),
          teamBlock,
        ],
      ),
    );
  }
}

class _CarouselArrowButton extends StatelessWidget {
  const _CarouselArrowButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.black.withOpacity(0.5),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Icon(icon, size: 22, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class _PersonChip extends StatefulWidget {
  const _PersonChip({
    required this.person,
    required this.isMentor,
  });

  final HackathonPerson person;
  final bool isMentor;

  @override
  State<_PersonChip> createState() => _PersonChipState();
}

class _PersonChipState extends State<_PersonChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final label = widget.person.role != null
        ? '${widget.person.name} (${widget.person.role})'
        : widget.person.name;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => UrlLauncherUtils.openExternalUrl(
          context,
          widget.person.linkedInUrl,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: _hovered ? colors.cardHoverBg : colors.cardBg,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _hovered
                  ? colors.accent
                  : (widget.isMentor
                      ? colors.accent.withOpacity(0.35)
                      : colors.border),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.isMentor
                    ? Icons.school_outlined
                    : Icons.person_outline_rounded,
                size: 14,
                color: widget.isMentor
                    ? colors.accentSoft
                    : colors.textSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.textPrimary,
                    fontSize: 12.5,
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Icon(
                Icons.north_east_rounded,
                size: 12,
                color: _hovered ? colors.accentSoft : colors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AchievementCard extends StatefulWidget {
  const _AchievementCard({required this.achievement});

  final AchievementModel achievement;

  @override
  State<_AchievementCard> createState() => _AchievementCardState();
}

class _AchievementCardState extends State<_AchievementCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final item = widget.achievement;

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
                  child: Icon(item.icon, size: 20, color: colors.accentSoft),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: colors.accent.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: colors.accent.withOpacity(0.35),
                    ),
                  ),
                  child: Text(
                    item.badgeLabel,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.accentSoft,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(item.title, style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              item.subtitle,
              style: textTheme.bodySmall?.copyWith(color: colors.accentSoft),
            ),
            const SizedBox(height: 14),
            for (final point in item.highlights) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: colors.accentSoft,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(point, style: textTheme.bodyMedium),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            if (item.links.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final link in item.links)
                    PortfolioButton(
                      label: link.label,
                      icon: link.icon,
                      variant: PortfolioButtonVariant.secondary,
                      compact: true,
                      onPressed: () => UrlLauncherUtils.openExternalUrl(
                        context,
                        link.url,
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/*
class _CertificationCard extends StatefulWidget {
  const _CertificationCard({required this.certification});

  final CertificationModel certification;

  @override
  State<_CertificationCard> createState() => _CertificationCardState();
}

class _CertificationCardState extends State<_CertificationCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final cert = widget.certification;
    final hasLink = cert.verificationUrl != null;

    return MouseRegion(
      cursor: hasLink ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: hasLink
            ? () => UrlLauncherUtils.openExternalUrl(
                  context,
                  cert.verificationUrl!,
                )
            : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: colors.cardBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _hovered
                  ? ColorPalette.azureSoft.withOpacity(0.65)
                  : ColorPalette.azureBlue.withOpacity(0.35),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[
                      Color(0xFF0078D4),
                      Color(0xFF0EA5E9),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.cloud_done_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cert.code,
                      style: textTheme.labelSmall?.copyWith(
                        color: ColorPalette.azureSoft,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      cert.title,
                      style: textTheme.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      cert.issuer,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (hasLink)
                Icon(
                  Icons.open_in_new_rounded,
                  size: 16,
                  color: colors.textSecondary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
*/
