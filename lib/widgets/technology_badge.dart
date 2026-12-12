import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';

/// Clean technology tag / pill without percentage meters.
class TechnologyBadge extends StatefulWidget {
  const TechnologyBadge({
    super.key,
    required this.label,
    this.highlighted = false,
    this.compact = false,
  });

  final String label;
  final bool highlighted;
  final bool compact;

  @override
  State<TechnologyBadge> createState() => _TechnologyBadgeState();
}

class _TechnologyBadgeState extends State<TechnologyBadge> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    final bgColor = widget.highlighted
        ? colors.accent.withOpacity(0.14)
        : (_hovered ? colors.cardHoverBg : colors.secondaryBg);
    final borderColor = widget.highlighted
        ? colors.accent.withOpacity(0.45)
        : (_hovered ? colors.accent.withOpacity(0.5) : colors.border);
    final textColor =
        widget.highlighted ? colors.accentSoft : colors.textPrimary;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.symmetric(
          horizontal: widget.compact ? 10 : 12,
          vertical: widget.compact ? 5 : 7,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor),
        ),
        child: Text(
          widget.label,
          style: textTheme.labelMedium?.copyWith(
            color: textColor,
            fontSize: widget.compact ? 12 : 12.5,
            letterSpacing: 0.15,
          ),
        ),
      ),
    );
  }
}
