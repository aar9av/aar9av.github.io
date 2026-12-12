import 'package:flutter/material.dart';

enum ScreenSizeType {
  mobile,
  tablet,
  desktop,
  largeDesktop,
}

/// Breakpoint and layout helpers for adapting across mobile, tablet,
/// standard desktop, and large desktop screens.
class ResponsiveUtils {
  ResponsiveUtils._();

  static const double mobileBreakpoint = 680;
  static const double tabletBreakpoint = 1024;
  static const double largeDesktopBreakpoint = 1360;

  static ScreenSizeType screenTypeForWidth(double width) {
    if (width < mobileBreakpoint) return ScreenSizeType.mobile;
    if (width < tabletBreakpoint) return ScreenSizeType.tablet;
    if (width < largeDesktopBreakpoint) return ScreenSizeType.desktop;
    return ScreenSizeType.largeDesktop;
  }

  static ScreenSizeType of(BuildContext context) {
    return screenTypeForWidth(MediaQuery.sizeOf(context).width);
  }

  static bool isMobile(BuildContext context) =>
      of(context) == ScreenSizeType.mobile;

  static bool isTablet(BuildContext context) =>
      of(context) == ScreenSizeType.tablet;

  static bool isDesktopOrLarger(BuildContext context) {
    final type = of(context);
    return type == ScreenSizeType.desktop ||
        type == ScreenSizeType.largeDesktop;
  }

  static double horizontalPadding(BuildContext context) {
    switch (of(context)) {
      case ScreenSizeType.mobile:
        return 20;
      case ScreenSizeType.tablet:
        return 36;
      case ScreenSizeType.desktop:
        return 48;
      case ScreenSizeType.largeDesktop:
        return 64;
    }
  }

  static double sectionVerticalPadding(BuildContext context) {
    switch (of(context)) {
      case ScreenSizeType.mobile:
        return 56;
      case ScreenSizeType.tablet:
        return 76;
      case ScreenSizeType.desktop:
      case ScreenSizeType.largeDesktop:
        return 96;
    }
  }

  static bool prefersReducedMotion(BuildContext context) {
    final mq = MediaQuery.maybeOf(context);
    if (mq == null) return false;
    return mq.disableAnimations || mq.accessibleNavigation;
  }
}

/// Constrains section content to a clean reading/engineering width while
/// applying responsive horizontal and vertical padding.
class ResponsiveSectionContainer extends StatelessWidget {
  const ResponsiveSectionContainer({
    super.key,
    required this.child,
    this.maxWidth = 1180,
    this.backgroundColor,
    this.verticalPadding,
    this.borderTop = false,
    this.borderBottom = false,
  });

  final Widget child;
  final double maxWidth;
  final Color? backgroundColor;
  final double? verticalPadding;
  final bool borderTop;
  final bool borderBottom;

  @override
  Widget build(BuildContext context) {
    final hPad = ResponsiveUtils.horizontalPadding(context);
    final vPad =
        verticalPadding ?? ResponsiveUtils.sectionVerticalPadding(context);
    final borderColor = Theme.of(context).dividerColor;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(
          top: borderTop ? BorderSide(color: borderColor) : BorderSide.none,
          bottom:
              borderBottom ? BorderSide(color: borderColor) : BorderSide.none,
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth + (hPad * 2)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
            child: child,
          ),
        ),
      ),
    );
  }
}
