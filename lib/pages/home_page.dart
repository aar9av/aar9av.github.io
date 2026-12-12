import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/responsive_utils.dart';
import '../models/project_model.dart';
import '../sections/about_section.dart';
import '../sections/achievements_section.dart';
import '../sections/contact_section.dart';
import '../sections/experience_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/grid_background.dart';
import 'project_detail_page.dart';

/// Main responsive single-page portfolio with smooth section scrolling,
/// active navigation indicator, and case study navigation.
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  final Map<PortfolioSectionId, GlobalKey> _sectionKeys =
      <PortfolioSectionId, GlobalKey>{
    for (final id in PortfolioSectionId.values) id: GlobalKey(),
  };

  PortfolioSectionId _activeSection = PortfolioSectionId.hero;
  bool _isProgrammaticScroll = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isProgrammaticScroll) return;

    PortfolioSectionId? candidate;
    double bestDistance = double.infinity;
    const referenceOffset = AppConstants.navBarHeight + 80;

    for (final entry in _sectionKeys.entries) {
      final ctx = entry.value.currentContext;
      if (ctx == null) continue;
      final renderBox = ctx.findRenderObject() as RenderBox?;
      if (renderBox == null || !renderBox.hasSize) continue;

      final topY = renderBox.localToGlobal(Offset.zero).dy;
      final distance = (topY - referenceOffset).abs();
      if (topY <= referenceOffset + 140 && distance < bestDistance) {
        bestDistance = distance;
        candidate = entry.key;
      }
    }

    if (candidate != null && candidate != _activeSection) {
      setState(() => _activeSection = candidate!);
    }
  }

  Future<void> _scrollToSection(PortfolioSectionId section) async {
    final targetContext = _sectionKeys[section]?.currentContext;
    if (targetContext == null) return;

    setState(() {
      _activeSection = section;
      _isProgrammaticScroll = true;
    });

    final reducedMotion = ResponsiveUtils.prefersReducedMotion(context);
    await Scrollable.ensureVisible(
      targetContext,
      duration:
          reducedMotion ? Duration.zero : const Duration(milliseconds: 560),
      curve: Curves.easeInOutCubic,
      alignment: 0.0,
    );

    if (mounted) {
      setState(() => _isProgrammaticScroll = false);
    }
  }

  void _openProjectDetail(ProjectModel project) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProjectDetailPage(
          project: project,
          isDarkMode: widget.isDarkMode,
          onToggleTheme: widget.onToggleTheme,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: MobileNavDrawer(
        activeSection: _activeSection,
        onNavigate: _scrollToSection,
      ),
      body: EngineeringGridBackground(
        child: Column(
          children: [
            CustomAppBar(
              activeSection: _activeSection,
              onNavigate: _scrollToSection,
              isDarkMode: widget.isDarkMode,
              onToggleTheme: widget.onToggleTheme,
              onOpenDrawer: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
            Expanded(
              child: Scrollbar(
                controller: _scrollController,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSectionId.hero],
                        child: HeroSection(
                          onExploreWork: () =>
                              _scrollToSection(PortfolioSectionId.projects),
                        ),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSectionId.experience],
                        child: const ExperienceSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSectionId.projects],
                        child: ProjectsSection(
                          onSelectProject: _openProjectDetail,
                        ),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSectionId.skills],
                        child: const SkillsSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSectionId.about],
                        child: const AboutSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSectionId.achievements],
                        child: const AchievementsSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSectionId.contact],
                        child: const ContactSection(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
