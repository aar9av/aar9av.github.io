import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';

enum PortfolioButtonVariant { primary, secondary, ghost }

/// Interactive button with subtle hover lift, border highlight, and press scale.
class PortfolioButton extends StatefulWidget {
  const PortfolioButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = PortfolioButtonVariant.primary,
    this.expand = false,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final PortfolioButtonVariant variant;
  final bool expand;
  final bool compact;

  @override
  State<PortfolioButton> createState() => _PortfolioButtonState();
}

class _PortfolioButtonState extends State<PortfolioButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;
    final enabled = widget.onPressed != null;

    Color bgColor;
    Color fgColor;
    Color borderColor;

    switch (widget.variant) {
      case PortfolioButtonVariant.primary:
        bgColor = _hovered && enabled
            ? ColorPalette.emeraldDark
            : colors.accent;
        fgColor = Colors.white;
        borderColor = bgColor;
      case PortfolioButtonVariant.secondary:
        bgColor = _hovered && enabled ? colors.cardHoverBg : colors.cardBg;
        fgColor = colors.textPrimary;
        borderColor = _hovered && enabled ? colors.accent : colors.border;
      case PortfolioButtonVariant.ghost:
        bgColor = _hovered && enabled
            ? colors.accent.withOpacity(0.1)
            : Colors.transparent;
        fgColor = colors.textPrimary;
        borderColor = Colors.transparent;
    }

    final horizontalPad = widget.compact ? 14.0 : 22.0;
    final verticalPad = widget.compact ? 10.0 : 14.0;

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _pressed ? 0.98 : 1.0,
          duration: const Duration(milliseconds: 110),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            width: widget.expand ? double.infinity : null,
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPad,
              vertical: verticalPad,
            ),
            decoration: BoxDecoration(
              color: enabled ? bgColor : bgColor.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor),
              boxShadow: widget.variant == PortfolioButtonVariant.primary &&
                      _hovered &&
                      enabled
                  ? [
                      BoxShadow(
                        color: colors.accent.withOpacity(0.28),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize:
                  widget.expand ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  Icon(widget.icon, size: widget.compact ? 16 : 18, color: fgColor),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    widget.label,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      color: fgColor,
                      fontSize: widget.compact ? 13 : 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
