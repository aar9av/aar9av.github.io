import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../core/utils/url_launcher_utils.dart';
import '../data/portfolio_data.dart';
import '../widgets/animated_section.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_header.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  bool _copiedEmail = false;

  Future<void> _handleCopyEmail() async {
    await UrlLauncherUtils.copyToClipboard(
      context,
      AppConstants.email,
      feedbackMessage: 'Email copied: ${AppConstants.email}',
    );
    if (!mounted) return;
    setState(() => _copiedEmail = true);
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copiedEmail = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = ResponsiveUtils.isMobile(context);
    final currentYear = DateTime.now().year;

    return ResponsiveSectionContainer(
      verticalPadding: isMobile ? 52 : 76,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedSection(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(isMobile ? 22 : 36),
              decoration: BoxDecoration(
                color: colors.cardBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: colors.border),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    colors.cardBg,
                    colors.accent.withOpacity(0.08),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    eyebrow: 'Contact',
                    title: PortfolioData.contactHeading,
                    subtitle: PortfolioData.contactDescription,
                  ),
                  const SizedBox(height: 28),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      PortfolioButton(
                        label: 'Email Me',
                        icon: Icons.mail_outline_rounded,
                        expand: isMobile,
                        onPressed: () => UrlLauncherUtils.openEmail(
                          context,
                          AppConstants.email,
                        ),
                      ),
                      PortfolioButton(
                        label: _copiedEmail
                            ? 'Email Copied'
                            : 'Copy Email (${AppConstants.email})',
                        icon: _copiedEmail
                            ? Icons.check_rounded
                            : Icons.copy_rounded,
                        variant: PortfolioButtonVariant.secondary,
                        expand: isMobile,
                        onPressed: _handleCopyEmail,
                      ),
                      PortfolioButton(
                        label: 'Download Resume',
                        icon: Icons.download_rounded,
                        variant: PortfolioButtonVariant.secondary,
                        expand: isMobile,
                        onPressed: () =>
                            UrlLauncherUtils.downloadResume(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Divider(color: colors.borderSubtle),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 14,
                    runSpacing: 10,
                    children: [
                      _DirectLinkTile(
                        icon: Icons.code_rounded,
                        label: 'GitHub',
                        value: 'github.com/aar9av',
                        onTap: () => UrlLauncherUtils.openExternalUrl(
                          context,
                          AppConstants.githubUrl,
                        ),
                      ),
                      _DirectLinkTile(
                        icon: Icons.work_outline_rounded,
                        label: 'LinkedIn',
                        value: 'linkedin.com/in/aar9av',
                        onTap: () => UrlLauncherUtils.openExternalUrl(
                          context,
                          AppConstants.linkedInUrl,
                        ),
                      ),
                      _DirectLinkTile(
                        icon: Icons.terminal_rounded,
                        label: 'LeetCode',
                        value: 'leetcode.com/u/aar9av',
                        onTap: () => UrlLauncherUtils.openExternalUrl(
                          context,
                          AppConstants.leetcodeUrl,
                        ),
                      ),
                      _DirectLinkTile(
                        icon: Icons.emoji_events_outlined,
                        label: 'CodeChef',
                        value: 'codechef.com/users/aar9av',
                        onTap: () => UrlLauncherUtils.openExternalUrl(
                          context,
                          AppConstants.codechefUrl,
                        ),
                      ),
                      const _DirectLinkTile(
                        icon: Icons.location_on_outlined,
                        label: 'Location',
                        value: AppConstants.location,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 44),
          Divider(color: colors.border),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'Designed & Developed by ${AppConstants.fullName}.',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              Text(
                '© $currentYear ${AppConstants.fullName}. Built with Flutter Web.',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DirectLinkTile extends StatefulWidget {
  const _DirectLinkTile({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  State<_DirectLinkTile> createState() => _DirectLinkTileState();
}

class _DirectLinkTileState extends State<_DirectLinkTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final interactive = widget.onTap != null;

    return MouseRegion(
      cursor:
          interactive ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: _hovered && interactive
                ? colors.cardHoverBg
                : colors.secondaryBg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hovered && interactive ? colors.accent : colors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 17, color: colors.accentSoft),
              const SizedBox(width: 10),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.label,
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.textMuted,
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      widget.value,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
