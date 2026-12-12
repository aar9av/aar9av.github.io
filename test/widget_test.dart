import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_v2/app.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpPortfolioAtSize(
    WidgetTester tester,
    Size viewportSize,
  ) async {
    tester.view.physicalSize = viewportSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData.fromView(tester.view).copyWith(
          disableAnimations: true,
        ),
        child: const PortfolioApp(),
      ),
    );
    await tester.pump();
  }

  testWidgets('Desktop layout renders hero, sections, and theme toggle',
      (WidgetTester tester) async {
    await pumpPortfolioAtSize(tester, const Size(1440, 900));

    expect(find.text('Arnav Gupta.'), findsOneWidget);
    expect(find.text('Software Developer at FIS Global.'), findsOneWidget);
    expect(find.text('Explore My Work'), findsOneWidget);
    expect(find.text('Download Resume'), findsAtLeastNWidgets(1));
    expect(find.text("Where I've been building."), findsOneWidget);
    expect(find.text('O(n²) → O(n)'), findsOneWidget);
    expect(
      find.text('Smart India Hackathon 2023 — Dak Ghar Niryat Kendra'),
      findsOneWidget,
    );
    expect(find.text('LeetCode Profile'), findsOneWidget);
    expect(find.text('CodeChef Profile'), findsAtLeastNWidgets(1));
    expect(
      find.text('Reward Max — AI-Powered Credit Card Optimizer'),
      findsOneWidget,
    );
    expect(
      find.text('Sicilian Defence — Interactive Chess Game'),
      findsOneWidget,
    );

    // Toggle theme from dark to light
    await tester.tap(find.byTooltip('Switch to light theme'));
    await tester.pump();
    expect(find.byTooltip('Switch to dark theme'), findsOneWidget);
  });

  testWidgets('Tablet layout renders cleanly with drawer button',
      (WidgetTester tester) async {
    await pumpPortfolioAtSize(tester, const Size(820, 1024));

    expect(find.byTooltip('Open navigation menu'), findsOneWidget);
    expect(find.text('Arnav Gupta.'), findsOneWidget);
    expect(find.text('Software Developer at FIS Global.'), findsOneWidget);
  });

  testWidgets('Mobile layout renders cleanly and opens navigation drawer',
      (WidgetTester tester) async {
    await pumpPortfolioAtSize(tester, const Size(390, 844));

    expect(find.byTooltip('Open navigation menu'), findsOneWidget);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pump();
    expect(find.text('Experience'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);
  });

  testWidgets('Clicking project card opens case study and image zooms',
      (WidgetTester tester) async {
    await pumpPortfolioAtSize(tester, const Size(1440, 900));

    final cardTitle =
        find.text('Reward Max — AI-Powered Credit Card Optimizer');
    await tester.ensureVisible(cardTitle);
    await tester.pump();
    await tester.tap(cardTitle);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Back to Portfolio'), findsOneWidget);
    expect(find.text('Architecture & Data Flow'), findsOneWidget);

    // Click screenshot in case study page to open zoomed preview
    await tester.tap(find.byTooltip('Click to zoom').first);
    await tester.pump();
    expect(find.byTooltip('Close preview'), findsOneWidget);
    expect(find.text('Pinch or scroll to zoom'), findsOneWidget);
  });
}
