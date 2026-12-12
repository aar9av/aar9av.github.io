/// Central configuration constants for personal identity, links, layout,
/// and configurable assets.
class AppConstants {
  AppConstants._();

  static const String fullName = 'Arnav Gupta';
  static const String brandTag = 'AG.';
  static const String roleTitle = 'Software Developer I';
  static const String company = 'FIS Global';
  static const String location = 'Pune, Maharashtra, India';
  static const String email = 'aaar9av@gmail.com';
  static const String linkedInUrl = 'https://www.linkedin.com/in/aar9av/';
  static const String githubUrl = 'https://github.com/aar9av';
  static const String leetcodeUrl = 'https://leetcode.com/u/aar9av/';
  static const String codechefUrl = 'https://www.codechef.com/users/aar9av';
  static const String existingPortfolioUrl = 'https://aar9av.github.io/';

  /// Place your CV PDF at `assets/resume/Arnav_Gupta_Resume.pdf` (or update
  /// this path) to enable one-click download/open in the browser.
  static const String resumeAssetPath = 'assets/resume/Arnav_Gupta_Resume.pdf';
  static const String resumeDownloadFileName = 'Arnav_Gupta_Resume.pdf';

  /// Hosted CV / Resume PDF link (Google Drive direct file view).
  static const String resumeExternalUrl =
      'https://drive.google.com/file/d/1yIfzQ2Pp7RqI3i8iXliRpfkhmBEH3d4Q/view?usp=drivesdk';

  // SEO strings
  static const String pageTitle =
      'Arnav Gupta | Software Developer | .NET Backend Engineer';
  static const String pageDescription =
      'Portfolio of Arnav Gupta, Software Developer at FIS Global, specializing '
      'in .NET backend engineering, scalable APIs, system design, performance '
      'optimization, and AI-powered applications.';

  // Layout constraints
  static const double maxContentWidth = 1180;
  static const double navBarHeight = 72;
  static const double sectionVerticalPaddingDesktop = 96;
  static const double sectionVerticalPaddingTablet = 76;
  static const double sectionVerticalPaddingMobile = 56;
}

enum PortfolioSectionId {
  hero('Home'),
  experience('Experience'),
  projects('Projects'),
  skills('Expertise'),
  about('About'),
  achievements('Milestones'),
  contact('Contact');

  const PortfolioSectionId(this.navLabel);
  final String navLabel;
}
