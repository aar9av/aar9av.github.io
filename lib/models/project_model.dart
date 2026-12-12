enum ProjectMockupType {
  rewardMax,
  sicilianDefence,
  comingSoon,
}

class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.subtitle,
    required this.category,
    required this.description,
    required this.architectureSummary,
    required this.techStack,
    required this.features,
    required this.engineeringHighlights,
    required this.mockupType,
    this.githubUrl,
    this.liveDemoUrl,
    this.screenshotAssets = const <String>[],
    this.isPlaceholder = false,
  });

  final String id;
  final String title;
  final String shortTitle;
  final String subtitle;
  final String category;
  final String description;
  final String architectureSummary;
  final List<String> techStack;
  final List<String> features;
  final List<String> engineeringHighlights;
  final ProjectMockupType mockupType;
  final String? githubUrl;
  final String? liveDemoUrl;

  /// Optional list of asset paths (e.g. `assets/images/projects/reward_max_1.png`).
  /// When non-empty, both `ProjectCard` and `ProjectDetailPage` render an
  /// interactive screenshot viewer instead of the illustrative mockup.
  final List<String> screenshotAssets;
  final bool isPlaceholder;
}
