import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';
import '../core/utils/url_launcher_utils.dart';
import 'primary_button.dart';

/// Sticky desktop header with active section highlight, theme switcher, and
/// mobile drawer trigger.
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.activeSection,
    required this.onNavigate,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenDrawer,
  });

  final PortfolioSectionId activeSection;
  final ValueChanged<PortfolioSectionId> onNavigate;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenDrawer;

  static const List<PortfolioSectionId> _navItems = <PortfolioSectionId>[
    PortfolioSectionId.experience,
    PortfolioSectionId.projects,
    PortfolioSectionId.skills,
    PortfolioSectionId.about,
    PortfolioSectionId.achievements,
    PortfolioSectionId.contact,
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = ResponsiveUtils.isDesktopOrLarger(context);
    final hPad = ResponsiveUtils.horizontalPadding(context);

    return Container(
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
                // Brand mark
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => onNavigate(PortfolioSectionId.hero),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colors.accent.withOpacity(0.14),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: colors.accent.withOpacity(0.5),
                            ),
                          ),
                          child: Text(
                            'AG',
                            style: textTheme.labelLarge?.copyWith(
                              color: colors.accentSoft,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          AppConstants.fullName,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (isDesktop) ...[
                  const SizedBox(width: 16),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: _navItems
                              .map(
                                (section) => _NavItemButton(
                                  label: section.navLabel,
                                  isActive: activeSection == section,
                                  onTap: () => onNavigate(section),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  _ThemeToggleButton(
                    isDarkMode: isDarkMode,
                    onToggle: onToggleTheme,
                  ),
                  const SizedBox(width: 10),
                  PortfolioButton(
                    label: 'Resume',
                    icon: Icons.download_rounded,
                    variant: PortfolioButtonVariant.secondary,
                    compact: true,
                    onPressed: () => UrlLauncherUtils.downloadResume(context),
                  ),
                ] else ...[
                  const Spacer(),
                  _ThemeToggleButton(
                    isDarkMode: isDarkMode,
                    onToggle: onToggleTheme,
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Open navigation menu',
                    onPressed: onOpenDrawer,
                    icon: Icon(
                      Icons.menu_rounded,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItemButton extends StatefulWidget {
  const _NavItemButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_NavItemButton> createState() => _NavItemButtonState();
}

class _NavItemButtonState extends State<_NavItemButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: textTheme.labelLarge?.copyWith(
                  fontSize: 13.5,
                  color: widget.isActive
                      ? colors.accentSoft
                      : (_hovered ? colors.textPrimary : colors.textSecondary),
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                height: 2,
                width: widget.isActive ? 18 : (_hovered ? 10 : 0),
                decoration: BoxDecoration(
                  color: colors.accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton({
    required this.isDarkMode,
    required this.onToggle,
  });

  final bool isDarkMode;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    return IconButton(
      tooltip: isDarkMode ? 'Switch to light theme' : 'Switch to dark theme',
      onPressed: onToggle,
      style: IconButton.styleFrom(
        backgroundColor: colors.cardBg,
        side: BorderSide(color: colors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: Icon(
          isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
          key: ValueKey<bool>(isDarkMode),
          size: 18,
          color: colors.textPrimary,
        ),
      ),
    );
  }
}

/// Compact navigation drawer for tablet and mobile screens.
class MobileNavDrawer extends StatelessWidget {
  const MobileNavDrawer({
    super.key,
    required this.activeSection,
    required this.onNavigate,
  });

  final PortfolioSectionId activeSection;
  final ValueChanged<PortfolioSectionId> onNavigate;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return Drawer(
      backgroundColor: colors.secondaryBg,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppConstants.fullName,
                    style: textTheme.titleLarge,
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close_rounded, color: colors.textSecondary),
                  ),
                ],
              ),
              Text(
                '${AppConstants.roleTitle} · ${AppConstants.company}',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              Divider(color: colors.border),
              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  children: PortfolioSectionId.values.map((section) {
                    final active = activeSection == section;
                    return ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      tileColor: active
                          ? colors.accent.withOpacity(0.12)
                          : null,
                      title: Text(
                        section.navLabel,
                        style: textTheme.titleSmall?.copyWith(
                          color:
                              active ? colors.accentSoft : colors.textPrimary,
                        ),
                      ),
                      trailing: active
                          ? Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: colors.accentSoft,
                            )
                          : null,
                      onTap: () {
                        Navigator.of(context).pop();
                        onNavigate(section);
                      },
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
              PortfolioButton(
                label: 'Download Resume',
                icon: Icons.download_rounded,
                expand: true,
                onPressed: () {
                  Navigator.of(context).pop();
                  UrlLauncherUtils.downloadResume(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
