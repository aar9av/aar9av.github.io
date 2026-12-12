import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/url_launcher_utils.dart';

/// Social and developer profile links for GitHub, LinkedIn, and Email.
class SocialLinks extends StatelessWidget {
  const SocialLinks({
    super.key,
    this.showLabels = false,
  });

  final bool showLabels;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        _SocialLinkButton(
          label: 'GitHub',
          icon: Icons.code_rounded,
          showLabel: showLabels,
          tooltip: 'GitHub — ${AppConstants.githubUrl}',
          onTap: () => UrlLauncherUtils.openExternalUrl(
            context,
            AppConstants.githubUrl,
          ),
        ),
        _SocialLinkButton(
          label: 'LinkedIn',
          icon: Icons.work_outline_rounded,
          showLabel: showLabels,
          tooltip: 'LinkedIn — ${AppConstants.linkedInUrl}',
          onTap: () => UrlLauncherUtils.openExternalUrl(
            context,
            AppConstants.linkedInUrl,
          ),
        ),
        _SocialLinkButton(
          label: 'Email',
          icon: Icons.mail_outline_rounded,
          showLabel: showLabels,
          tooltip: 'Email — ${AppConstants.email}',
          onTap: () => UrlLauncherUtils.openEmail(context, AppConstants.email),
        ),
      ],
    );
  }
}

class _SocialLinkButton extends StatefulWidget {
  const _SocialLinkButton({
    required this.label,
    required this.icon,
    required this.showLabel,
    required this.tooltip,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool showLabel;
  final String tooltip;
  final VoidCallback onTap;

  @override
  State<_SocialLinkButton> createState() => _SocialLinkButtonState();
}

class _SocialLinkButtonState extends State<_SocialLinkButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: EdgeInsets.symmetric(
              horizontal: widget.showLabel ? 14 : 11,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: _hovered ? colors.cardHoverBg : colors.cardBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _hovered ? colors.accent : colors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  widget.icon,
                  size: 18,
                  color: _hovered ? colors.accentSoft : colors.textPrimary,
                ),
                if (widget.showLabel) ...[
                  const SizedBox(width: 8),
                  Text(
                    widget.label,
                    style: textTheme.labelMedium?.copyWith(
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
