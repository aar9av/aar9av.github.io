import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../core/utils/responsive_utils.dart';

/// Consistent section header with monospace-style eyebrow label, bold
/// editorial title, and optional supporting description.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = ResponsiveUtils.isMobile(context);

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 2,
              decoration: BoxDecoration(
                color: colors.accent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                eyebrow.toUpperCase(),
                style: textTheme.labelSmall?.copyWith(
                  color: colors.accentSoft,
                  letterSpacing: 1.4,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          title,
          style: isMobile
              ? textTheme.displaySmall
              : textTheme.displayMedium?.copyWith(fontSize: 38),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              subtitle!,
              style: textTheme.bodyLarge,
            ),
          ),
        ],
      ],
    );
  }
}
