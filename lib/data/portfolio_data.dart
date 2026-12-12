import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../models/achievement_model.dart';
import '../models/note_model.dart';
import '../models/skill_model.dart';

/// Structured content for Hero, About, Skills, Achievements, Certifications,
/// Education, and Contact sections.
class PortfolioData {
  PortfolioData._();

  // Hero Section
  static const String heroIntroLabel = 'Hi, my name is';
  static const String heroHeadline = 'Arnav Gupta.';
  static const String heroSubtitle = 'Software Developer at FIS Global.';
  static const String heroDescription =
      'I specialize in backend engineering, scalable APIs, performance '
      'optimization, and AI-powered applications using .NET and modern '
      'technologies.';
  static const List<String> heroTechHighlights = <String>[
    'C#',
    '.NET',
    'Backend Engineering',
    'System Design',
    'AI Integration',
  ];

  // About Section
  static const String aboutHeading = 'A little about my journey.';
  static const List<String> aboutParagraphs = <String>[
    'I am a software developer focused on building reliable, efficient, and '
        'scalable software systems. My primary expertise lies in backend '
        'engineering with C# and the .NET ecosystem—designing RESTful APIs, '
        'optimizing database access patterns, strengthening application '
        'security, and thinking through system architecture.',
    'My journey spans from completing my Master of Computer Applications (MCA) '
        'at NIT Bhopal to engineering enterprise financial software at FIS '
        'Global. Alongside enterprise backend development, I enjoy independent '
        'product development—building mobile applications and experimenting '
        'with practical AI integrations.',
  ];

  static const List<String> engineeringInterests = <String>[
    'Backend engineering',
    'Building scalable APIs',
    'System design & software architecture',
    'Database performance optimization',
    'Application security',
    'AI-powered software products',
    'Mobile application development',
  ];

  static const List<JourneyMilestone> journeyTimeline = <JourneyMilestone>[
    JourneyMilestone(
      period: '2022–2025',
      title: 'Master of Computer Applications (MCA)',
      organization: 'National Institute of Technology, Bhopal',
      description:
          'Built a strong foundation in data structures, algorithms, database '
          'systems, software architecture, and competitive programming (CGPA: 8.28).',
      isCurrent: false,
    ),
    JourneyMilestone(
      period: 'January 2025 – Present',
      title: 'Software Developer I',
      organization: 'FIS Global · Pune, India',
      description:
          'Engineering enterprise backend systems with C# and .NET, integrating '
          'external regulatory APIs, resolving security vulnerabilities, and '
          'optimizing data access performance.',
      isCurrent: true,
    ),
  ];

  // Technical Expertise Section
  static const String skillsHeading = 'Technologies I work with.';
  static const String skillsSubheading =
      'A practical stack centered on .NET backend systems, relational '
      'databases, cloud fundamentals, cross-platform mobile apps, and AI integration.';

  static const List<SkillCategoryModel> skillCategories = <SkillCategoryModel>[
    SkillCategoryModel(
      title: 'Backend Engineering',
      subtitle: 'Enterprise APIs, data access, and server-side architecture',
      icon: Icons.dns_rounded,
      skills: <String>[
        'C#',
        '.NET',
        'ASP.NET Core',
        'ASP.NET MVC',
        'Web API',
        'Entity Framework Core',
        'LINQ',
      ],
    ),
    SkillCategoryModel(
      title: 'Programming Languages',
      subtitle: 'Strongly typed systems and multi-paradigm development',
      icon: Icons.code_rounded,
      skills: <String>[
        'C#',
        'C++',
        'Dart',
      ],
    ),
    SkillCategoryModel(
      title: 'Architecture & Engineering',
      subtitle: 'Maintainable services, security, and design fundamentals',
      icon: Icons.account_tree_rounded,
      skills: <String>[
        'System Design (HLD/LLD)',
        'Microservices',
        'SOLID Principles',
        'Design Patterns',
        'Dependency Injection',
        'RESTful APIs',
        'Authentication & Authorization',
      ],
    ),
    SkillCategoryModel(
      title: 'Databases & Cloud',
      subtitle: 'Relational storage, query tuning, and cloud infrastructure',
      icon: Icons.storage_rounded,
      skills: <String>[
        'SQL',
        'MySQL',
        'PostgreSQL',
        'Microsoft Azure',
        'Firebase',
      ],
    ),
    SkillCategoryModel(
      title: 'Mobile Development',
      subtitle: 'Cross-platform consumer and utility applications',
      icon: Icons.phone_android_rounded,
      skills: <String>[
        'Flutter',
        '.NET MAUI',
        'Dart',
      ],
    ),
    SkillCategoryModel(
      title: 'AI & Tools',
      subtitle: 'Applied LLM workflows, API testing, caching, and security',
      icon: Icons.auto_awesome_rounded,
      skills: <String>[
        'Google Gemini AI',
        'Git',
        'GitHub',
        'Bruno',
        'In-Memory Caching',
        'Web Security',
      ],
    ),
  ];

  // Achievements & Certifications
  static const String achievementsHeading = 'Milestones & Recognition.';

  static const HackathonShowcaseModel sihShowcase = HackathonShowcaseModel(
    title: 'Smart India Hackathon 2023',
    projectName: 'Dak Ghar Niryat Kendra',
    ministry: 'Ministry of Communication · SIH Grand Finale',
    badgeLabel: 'Grand Finale Top 5',
    imageAssets: <String>[
      'assets/images/sih/SIH1.jpg',
      'assets/images/sih/SIH2.jpg',
      'assets/images/sih/SIH3.jpg',
      'assets/images/sih/SIH4.jpg',
      'assets/images/sih/SIH5.jpg',
      'assets/images/sih/SIH6.jpg',
    ],
    paragraphs: <String>[
      'In the Smart India Hackathon, our team worked on a project under the '
          'Ministry of Communication called "Dak Ghar Niryat Kendra." We '
          'created a platform to help small traders and artisans showcase and '
          'sell their products to buyers around the world using India’s postal '
          'services, making it easier and cheaper for them to manage '
          'international deliveries.',
      'Among all the teams, we were the only ones to qualify through both the '
          'internal and idea selection rounds, earning the opportunity to '
          'compete as one of the top 5 finalists in the SIH Grand Finale.',
    ],
    officialWebsiteUrl: 'https://www.sih.gov.in/',
    presentationUrl:
        'https://docs.google.com/presentation/d/1DG185WlxIjpaNpD3nT2rBmfjfXARH2Pd/edit?usp=sharing&ouid=111937548285814642712&rtpof=true&sd=true',
    certificateUrl:
        'https://drive.google.com/file/d/1cvWsfQL2umoz_D-u6nW03tEHMsp4ERW-/view?usp=sharing',
    mentors: <HackathonPerson>[
      HackathonPerson(
        name: 'Pappu Kumar Yadav',
        role: 'Mentor',
        linkedInUrl:
            'https://www.linkedin.com/in/pappu-kumar-yadav-abba8a75/',
      ),
      HackathonPerson(
        name: 'Ravi Dixit',
        role: 'Mentor',
        linkedInUrl: 'https://www.linkedin.com/in/ravi-dixit-51101a79/',
      ),
    ],
    teamMembers: <HackathonPerson>[
      HackathonPerson(
        name: 'Shantanu Kaushik',
        role: 'Team Leader',
        linkedInUrl: 'https://www.linkedin.com/in/shantanu-kaushik-731258176/',
      ),
      HackathonPerson(
        name: 'Arnav Gupta',
        linkedInUrl: AppConstants.linkedInUrl,
      ),
      HackathonPerson(
        name: 'Shivam Gupta',
        linkedInUrl: 'https://www.linkedin.com/in/shivamgupta34/',
      ),
      HackathonPerson(
        name: 'Neeraj Kumar Meena',
        linkedInUrl: 'https://www.linkedin.com/in/kumar-neeraj-2019/',
      ),
      HackathonPerson(
        name: 'Shreya Chaudhary',
        linkedInUrl: 'https://www.linkedin.com/in/shreya-chaudhary-44a2b6249/',
      ),
      HackathonPerson(
        name: 'Seema',
        linkedInUrl: 'https://www.linkedin.com/in/seema-saharan-54123624b/',
      ),
    ],
  );

  static const List<AchievementModel> achievements = <AchievementModel>[
    AchievementModel(
      title: 'CodeChef Competitive Programming',
      subtitle: '3-Star Programmer · Max Rating 1756',
      badgeLabel: 'Global Rank 9',
      icon: Icons.insights_rounded,
      highlights: <String>[
        'Achieved a maximum rating of 1756 (3-Star) on CodeChef.',
        'Secured Global Rank 9 in CodeChef Starter 86.',
      ],
      links: <ProfileLink>[
        ProfileLink(
          label: 'CodeChef Profile',
          url: AppConstants.codechefUrl,
          icon: Icons.code_rounded,
        ),
      ],
    ),
    AchievementModel(
      title: 'Algorithmic Problem Solving',
      subtitle: 'Data Structures & Algorithms',
      badgeLabel: '400+ Problems',
      icon: Icons.psychology_rounded,
      highlights: <String>[
        'Solved 400+ Data Structures and Algorithms problems across multiple coding platforms.',
      ],
      links: <ProfileLink>[
        ProfileLink(
          label: 'LeetCode Profile',
          url: AppConstants.leetcodeUrl,
          icon: Icons.terminal_rounded,
        ),
        ProfileLink(
          label: 'CodeChef Profile',
          url: AppConstants.codechefUrl,
          icon: Icons.code_rounded,
        ),
      ],
    ),
  ];

  static const List<CertificationModel> certifications = <CertificationModel>[
    CertificationModel(
      code: 'AZ-900',
      title: 'Microsoft Certified: Azure Fundamentals',
      issuer: 'Microsoft Azure',
    ),
    CertificationModel(
      code: 'AZ-104',
      title: 'Microsoft Certified: Azure Administrator Associate',
      issuer: 'Microsoft Azure',
    ),
  ];

  // Education
  static const String educationHeading = 'Academic Foundation.';
  static const String institutionName =
      'National Institute of Technology, Bhopal';
  static const String degreeName = 'Master of Computer Applications (MCA)';
  static const String educationPeriod = '2022–2025';
  static const String educationCgpa = '8.28';

  // Contact Section
  static const String contactHeading =
      "Have an interesting idea? Let's connect.";
  static const String contactDescription =
      "I'm always interested in connecting with developers, engineers, and "
      'people building interesting products and technology.';
}
