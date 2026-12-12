import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';
import '../models/project_model.dart';

/// Displays real project screenshots (single image or multi-image carousel)
/// when `project.screenshotAssets` is populated, and gracefully falls back to
/// the tailored `ProjectMockupView` when empty or missing.
class ProjectMediaPreview extends StatefulWidget {
  const ProjectMediaPreview({
    super.key,
    required this.project,
    this.compact = false,
    this.enableImageZoom = false,
  });

  final ProjectModel project;
  final bool compact;
  final bool enableImageZoom;

  @override
  State<ProjectMediaPreview> createState() => _ProjectMediaPreviewState();
}

class _ProjectMediaPreviewState extends State<ProjectMediaPreview> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _openLightbox(int initialIndex) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.88),
      builder: (_) => _ScreenshotLightboxDialog(
        project: widget.project,
        initialIndex: initialIndex,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final assets = widget.project.screenshotAssets;
    if (assets.isEmpty) {
      return ProjectMockupView(
        mockupType: widget.project.mockupType,
        compact: widget.compact,
      );
    }

    final colors = context.portfolioColors;

    return LayoutBuilder(
      builder: (context, constraints) {
        final canShowMultiStrip =
            assets.length >= 2 &&
            assets.length <= 3 &&
            constraints.maxWidth >= 420;

        // Render 2 or 3 portrait app screenshots side-by-side in crisp framed
        // bezels on wider containers so all views remain visible without cropping.
        if (canShowMultiStrip) {
          final frameHeight = widget.compact ? 250.0 : 340.0;
          final gap = widget.compact ? 10.0 : 18.0;
          return Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: widget.compact ? 12 : 24,
              vertical: widget.compact ? 16 : 22,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  Color(0xFF0B1120),
                  Color(0xFF132033),
                ],
              ),
              border: Border.all(color: colors.border),
            ),
            child: SizedBox(
              height: frameHeight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < assets.length; i++) ...[
                    Expanded(
                      child: Center(
                        child: _ZoomableFrame(
                          enabled: widget.enableImageZoom,
                          onTap: () => _openLightbox(i),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: ColorPalette.emerald.withOpacity(0.32),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.35),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Image.asset(
                              assets[i],
                              fit: BoxFit.contain,
                              semanticLabel:
                                  '${widget.project.shortTitle} screenshot ${i + 1}',
                              errorBuilder: (_, __, ___) =>
                                  _CompactImageFallback(
                                title: widget.project.shortTitle,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (i < assets.length - 1) SizedBox(width: gap),
                  ],
                ],
              ),
            ),
          );
        }

        final hasMultiple = assets.length > 1;

        return Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colors.border),
                color: const Color(0xFF0B1120),
              ),
              clipBehavior: Clip.antiAlias,
              child: SizedBox(
                height: widget.compact ? 268.0 : 340.0,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PageView.builder(
                      controller: _pageController,
                      itemCount: assets.length,
                      onPageChanged: (idx) =>
                          setState(() => _currentPage = idx),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(12),
                          child: _ZoomableFrame(
                            enabled: widget.enableImageZoom,
                            onTap: () => _openLightbox(index),
                            child: Image.asset(
                              assets[index],
                              fit: BoxFit.contain,
                              semanticLabel:
                                  '${widget.project.shortTitle} screenshot ${index + 1}',
                              errorBuilder: (_, __, ___) =>
                                  _CompactImageFallback(
                                title: widget.project.shortTitle,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    if (hasMultiple) ...[
                      Positioned(
                        left: 8,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _PreviewArrowButton(
                            icon: Icons.chevron_left_rounded,
                            tooltip: 'Previous screenshot',
                            onTap: () => _goToPage(
                              (_currentPage - 1 + assets.length) %
                                  assets.length,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _PreviewArrowButton(
                            icon: Icons.chevron_right_rounded,
                            tooltip: 'Next screenshot',
                            onTap: () =>
                                _goToPage((_currentPage + 1) % assets.length),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (hasMultiple) ...[
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < assets.length; i++)
                    GestureDetector(
                      onTap: () => _goToPage(i),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: _currentPage == i ? 20 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: _currentPage == i
                                ? colors.accent
                                : colors.border,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

class _CompactImageFallback extends StatelessWidget {
  const _CompactImageFallback({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      color: const Color(0xFF111827),
      padding: const EdgeInsets.all(10),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.image_outlined,
            size: 24,
            color: ColorPalette.emeraldSoft,
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: ColorPalette.darkTextSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _ZoomableFrame extends StatefulWidget {
  const _ZoomableFrame({
    required this.enabled,
    required this.onTap,
    required this.child,
  });

  final bool enabled;
  final VoidCallback onTap;
  final Widget child;

  @override
  State<_ZoomableFrame> createState() => _ZoomableFrameState();
}

class _ZoomableFrameState extends State<_ZoomableFrame> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;

    return Tooltip(
      message: 'Click to zoom',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedScale(
                scale: _hovered ? 1.025 : 1.0,
                duration: const Duration(milliseconds: 160),
                curve: Curves.easeOutCubic,
                child: widget.child,
              ),
              Positioned(
                right: 8,
                bottom: 8,
                child: AnimatedOpacity(
                  opacity: _hovered ? 1.0 : 0.72,
                  duration: const Duration(milliseconds: 160),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xCC0B1120),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ColorPalette.emerald.withOpacity(0.5),
                      ),
                    ),
                    child: const Icon(
                      Icons.zoom_in_rounded,
                      size: 16,
                      color: ColorPalette.emeraldSoft,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScreenshotLightboxDialog extends StatefulWidget {
  const _ScreenshotLightboxDialog({
    required this.project,
    required this.initialIndex,
  });

  final ProjectModel project;
  final int initialIndex;

  @override
  State<_ScreenshotLightboxDialog> createState() =>
      _ScreenshotLightboxDialogState();
}

class _ScreenshotLightboxDialogState extends State<_ScreenshotLightboxDialog> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final assets = widget.project.screenshotAssets;
    final textTheme = Theme.of(context).textTheme;
    final hasMultiple = assets.length > 1;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              behavior: HitTestBehavior.translucent,
            ),
          ),
          Column(
            children: [
              // Top bar
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xE60B1120),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: ColorPalette.darkBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${widget.project.shortTitle} · ${_currentIndex + 1} / ${assets.length}',
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(
                          color: ColorPalette.darkTextPrimary,
                        ),
                      ),
                    ),
                    if (MediaQuery.sizeOf(context).width >= 520) ...[
                      Text(
                        'Pinch or scroll to zoom',
                        style: textTheme.bodySmall?.copyWith(
                          color: ColorPalette.darkTextSecondary,
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    IconButton(
                      tooltip: 'Close preview',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: ColorPalette.darkTextPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Main zoomable image viewer
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PageView.builder(
                      controller: _pageController,
                      itemCount: assets.length,
                      onPageChanged: (idx) =>
                          setState(() => _currentIndex = idx),
                      itemBuilder: (context, index) {
                        return InteractiveViewer(
                          minScale: 1.0,
                          maxScale: 4.0,
                          child: Center(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: ColorPalette.emerald.withOpacity(0.4),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.55),
                                    blurRadius: 32,
                                  ),
                                ],
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Image.asset(
                                assets[index],
                                fit: BoxFit.contain,
                                semanticLabel:
                                    '${widget.project.shortTitle} zoomed screenshot ${index + 1}',
                                errorBuilder: (_, __, ___) =>
                                    _CompactImageFallback(
                                  title: widget.project.shortTitle,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    if (hasMultiple) ...[
                      Positioned(
                        left: 10,
                        child: _PreviewArrowButton(
                          icon: Icons.chevron_left_rounded,
                          tooltip: 'Previous screenshot',
                          onTap: () => _goTo(
                            (_currentIndex - 1 + assets.length) % assets.length,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 10,
                        child: _PreviewArrowButton(
                          icon: Icons.chevron_right_rounded,
                          tooltip: 'Next screenshot',
                          onTap: () =>
                              _goTo((_currentIndex + 1) % assets.length),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (hasMultiple) ...[
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < assets.length; i++)
                      GestureDetector(
                        onTap: () => _goTo(i),
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentIndex == i ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _currentIndex == i
                                  ? ColorPalette.emeraldSoft
                                  : ColorPalette.darkBorder,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _PreviewArrowButton extends StatelessWidget {
  const _PreviewArrowButton({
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
        color: Colors.black.withOpacity(0.55),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Icon(icon, size: 20, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

/// Builds distinctive illustrative mockups tailored to each project so no two
/// project presentations feel like generic templates.
class ProjectMockupView extends StatelessWidget {
  const ProjectMockupView({
    super.key,
    required this.mockupType,
    this.compact = false,
  });

  final ProjectMockupType mockupType;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    switch (mockupType) {
      case ProjectMockupType.rewardMax:
        return _RewardMaxMockup(compact: compact);
      case ProjectMockupType.sicilianDefence:
        return _SicilianDefenceMockup(compact: compact);
      case ProjectMockupType.comingSoon:
        return const _ComingSoonMockup();
    }
  }
}

class _RewardMaxMockup extends StatelessWidget {
  const _RewardMaxMockup({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(compact ? 16 : 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFF0F172A),
            Color(0xFF132238),
            Color(0xFF0B1120),
          ],
        ),
        border: Border.all(
          color: ColorPalette.emerald.withOpacity(0.28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top bar: app indicator + cache hit pill
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: ColorPalette.emerald.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: ColorPalette.emerald.withOpacity(0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      size: 13,
                      color: ColorPalette.emeraldSoft,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Gemini AI Engine',
                      style: textTheme.labelSmall?.copyWith(
                        color: ColorPalette.emeraldSoft,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Caching · .NET 10 · Neon DB',
                  style: textTheme.labelSmall?.copyWith(
                    color: ColorPalette.darkTextSecondary,
                    fontSize: 10,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Expense Category Selector
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ExpenseChip(
                icon: Icons.flight_takeoff_rounded,
                label: 'Flights',
                selected: true,
              ),
              _ExpenseChip(
                icon: Icons.local_movies_rounded,
                label: 'Movies',
                selected: false,
              ),
              _ExpenseChip(
                icon: Icons.restaurant_rounded,
                label: 'Dining',
                selected: false,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Stylized Credit Card + AI Recommendation Card
          LayoutBuilder(
            builder: (context, constraints) {
              final stackVertically = constraints.maxWidth < 380;
              final cardMockup = Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[
                      Color(0xFF1E293B),
                      Color(0xFF0F292E),
                    ],
                  ),
                  border: Border.all(
                    color: ColorPalette.emeraldSoft.withOpacity(0.35),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'SAVED CARD (LOCAL)',
                          style: textTheme.labelSmall?.copyWith(
                            color: ColorPalette.darkTextSecondary,
                            fontSize: 9.5,
                          ),
                        ),
                        const Icon(
                          Icons.credit_card_rounded,
                          size: 16,
                          color: ColorPalette.emeraldSoft,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '••••  ••••  ••••  4821',
                      style: textTheme.titleSmall?.copyWith(
                        color: ColorPalette.darkTextPrimary,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Travel Rewards Card',
                      style: textTheme.bodySmall?.copyWith(
                        color: ColorPalette.darkTextSecondary,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              );

              final aiMatch = Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: ColorPalette.emerald.withOpacity(0.45),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: ColorPalette.emeraldSoft,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'OPTIMAL MATCH',
                          style: textTheme.labelSmall?.copyWith(
                            color: ColorPalette.emeraldSoft,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Airline Portal / Partner App',
                      style: textTheme.titleSmall?.copyWith(
                        color: ColorPalette.darkTextPrimary,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Suggested card + platform combo cached via .NET 10 & Neon PostgreSQL',
                      style: textTheme.bodySmall?.copyWith(
                        color: ColorPalette.darkTextSecondary,
                        fontSize: 11.5,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              );

              if (stackVertically) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    cardMockup,
                    const SizedBox(height: 10),
                    aiMatch,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: cardMockup),
                  const SizedBox(width: 12),
                  Expanded(child: aiMatch),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ExpenseChip extends StatelessWidget {
  const _ExpenseChip({
    required this.icon,
    required this.label,
    required this.selected,
  });

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: selected
            ? ColorPalette.emerald.withOpacity(0.18)
            : const Color(0xFF172033),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected ? ColorPalette.emerald : const Color(0xFF243047),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 13,
            color: selected
                ? ColorPalette.emeraldSoft
                : ColorPalette.darkTextSecondary,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              fontSize: 11.5,
              color: selected
                  ? ColorPalette.darkTextPrimary
                  : ColorPalette.darkTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SicilianDefenceMockup extends StatelessWidget {
  const _SicilianDefenceMockup({required this.compact});

  final bool compact;

  static const Map<String, String> _boardPieces = <String, String>{
    '0,0': '♜',
    '0,1': '♞',
    '0,2': '♝',
    '0,3': '♛',
    '0,4': '♚',
    '0,5': '♝',
    '0,6': '♞',
    '0,7': '♜',
    '1,0': '♟',
    '1,1': '♟',
    '1,3': '♟',
    '1,4': '♟',
    '1,5': '♟',
    '1,6': '♟',
    '1,7': '♟',
    '3,2': '♟', // c5 (Sicilian Defence)
    '4,4': '♙', // e4
    '5,5': '♘', // Nf3
    '6,0': '♙',
    '6,1': '♙',
    '6,2': '♙',
    '6,3': '♙',
    '6,5': '♙',
    '6,6': '♙',
    '6,7': '♙',
    '7,0': '♖',
    '7,1': '♘',
    '7,2': '♗',
    '7,3': '♕',
    '7,4': '♔',
    '7,5': '♗',
    '7,7': '♖',
  };

  static const Set<String> _highlightedMoves = <String>{
    '3,4',
    '3,6',
    '4,3',
    '4,7',
  };

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(compact ? 16 : 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0xFF0E1525),
        border: Border.all(color: const Color(0xFF28354E)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 370;
          final boardSize = isNarrow ? 192.0 : (compact ? 196.0 : 224.0);

          final boardWidget = Container(
            width: boardSize,
            height: boardSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: ColorPalette.emerald.withOpacity(0.45),
                width: 1.5,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
              ),
              itemCount: 64,
              itemBuilder: (context, index) {
                final row = index ~/ 8;
                final col = index % 8;
                final key = '$row,$col';
                final isDarkSquare = (row + col).isOdd;
                final isSelected = key == '5,5';
                final isLegalMove = _highlightedMoves.contains(key);
                final piece = _boardPieces[key];

                return Container(
                  color: isSelected
                      ? ColorPalette.emerald.withOpacity(0.45)
                      : (isDarkSquare
                          ? const Color(0xFF1E293B)
                          : const Color(0xFF334155)),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (isLegalMove)
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: ColorPalette.emeraldSoft
                                .withOpacity(0.85),
                            shape: BoxShape.circle,
                          ),
                        ),
                      if (piece != null)
                        Text(
                          piece,
                          style: TextStyle(
                            fontSize: boardSize / 11.2,
                            height: 1,
                            color: row < 4
                                ? const Color(0xFFCBD5E1)
                                : const Color(0xFFF8FAFC),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          );

          final statusPanel = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: ColorPalette.emerald.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: ColorPalette.emerald.withOpacity(0.4),
                  ),
                ),
                child: Text(
                  '1. e4 c5 · Sicilian',
                  style: textTheme.labelSmall?.copyWith(
                    color: ColorPalette.emeraldSoft,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const _StatusRow(
                icon: Icons.smart_toy_outlined,
                label: 'AI Opponent',
                value: 'Gemini AI Ready',
              ),
              const SizedBox(height: 8),
              const _StatusRow(
                icon: Icons.rule_rounded,
                label: 'Rules Engine',
                value: 'Castling · Promotion · Mate',
              ),
            ],
          );

          if (isNarrow) {
            return Column(
              children: [
                Center(child: boardWidget),
                const SizedBox(height: 14),
                statusPanel,
              ],
            );
          }

          return Row(
            children: [
              boardWidget,
              const SizedBox(width: 18),
              Expanded(child: statusPanel),
            ],
          );
        },
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: ColorPalette.emeraldSoft),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.labelSmall?.copyWith(
                  color: ColorPalette.darkTextMuted,
                  fontSize: 10,
                ),
              ),
              Text(
                value,
                style: textTheme.bodySmall?.copyWith(
                  color: ColorPalette.darkTextPrimary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ComingSoonMockup extends StatelessWidget {
  const _ComingSoonMockup();

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      constraints: const BoxConstraints(minHeight: 170),
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: colors.secondaryBg,
        border: Border.all(color: colors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.accent.withOpacity(0.12),
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.accent.withOpacity(0.35),
              ),
            ),
            child: Icon(
              Icons.layers_outlined,
              size: 26,
              color: colors.accentSoft,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Upcoming Engineering Builds',
            style: textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          Text(
            'Backend architectures, AI tools & mobile experiments',
            textAlign: TextAlign.center,
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
