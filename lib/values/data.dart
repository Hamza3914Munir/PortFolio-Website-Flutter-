part of 'values.dart';

class Data {
  static List<SocialButtonData> socialData = [
    SocialButtonData(
      tag: StringConst.GITHUB_URL,
      iconData: AppIcons.github,
      url: StringConst.GITHUB_URL,
    ),
    SocialButtonData(
      tag: StringConst.LINKED_IN_URL,
      iconData: AppIcons.linkedin,
      url: StringConst.LINKED_IN_URL,
    ),
    SocialButtonData(
      tag: StringConst.YOUTUBE_URL,
      iconData: AppIcons.youtube,
      url: StringConst.YOUTUBE_URL,
    ),
  ];
  static List<SocialButton2Data> socialData2 = [
    SocialButton2Data(
      title: "GitHub",
      iconData: AppIcons.github,
      url: StringConst.GITHUB_URL,
      titleColor: AppColors.blue300,
      buttonColor: AppColors.blue300,
      iconColor: AppColors.white,
    ),
    SocialButton2Data(
      title: "LinkedIn",
      iconData: AppIcons.linkedin,
      url: StringConst.LINKED_IN_URL,
      titleColor: AppColors.pink300,
      buttonColor: AppColors.pink300,
      iconColor: AppColors.white,
    ),
    SocialButton2Data(
      title: "YouTube",
      iconData: AppIcons.youtube,
      url: StringConst.YOUTUBE_URL,
      titleColor: AppColors.yellow300,
      buttonColor: AppColors.yellow300,
      iconColor: AppColors.white,
    ),
  ];

  static List<SkillLevelData> skillLevelData = [
    SkillLevelData(skill: StringConst.TOOLS_1_NAME, level: 90), // Flutter / Dart
    SkillLevelData(skill: StringConst.TOOLS_2_NAME, level: 90), // Firebase & Supabase
    SkillLevelData(skill: StringConst.TOOLS_3_NAME, level: 75), // AI / ML Integration
    SkillLevelData(
        skill: StringConst.TOOLS_4_NAME,
        level: 80), // SQL Databases (MySQL, PostgreSQL, SQLite / Sqflite)
    SkillLevelData(
        skill: StringConst.TOOLS_5_NAME,
        level: 85), // CI/CD Pipeline & Deployment
    SkillLevelData(
        skill: StringConst.TOOLS_6_NAME,
        level: 65), // Django / Django REST Framework (DRF)
    SkillLevelData(skill: StringConst.TOOLS_7_NAME, level: 45), // Kotlin (Android)
    SkillLevelData(skill: StringConst.TOOLS_8_NAME, level: 40), // Swift (iOS)
    SkillLevelData(skill: StringConst.TOOLS_9_NAME, level: 60), // React Native
    SkillLevelData(
        skill: StringConst.TOOLS_10_NAME, level: 90), // Teaching & Research
  ];

  static List<SkillCardData> skillCardData = [
    SkillCardData(
      title: StringConst.SKILLS_1,
      description: StringConst.SKILLS_1_DESC,
      iconData: Icons.phone_android,
    ),
    SkillCardData(
      title: "",
      description: "",
      iconData: Icons.pages_outlined,
    ), //not being used
    SkillCardData(
      title: StringConst.SKILLS_2,
      description: StringConst.SKILLS_2_DESC,
      iconData: AppIcons.youtube,
    ),
    SkillCardData(
      title: StringConst.SKILLS_3,
      description: StringConst.SKILLS_3_DESC,
      iconData: Icons.science,
    ),
    SkillCardData(
      title: StringConst.SKILLS_4,
      description: StringConst.SKILLS_4_DESC,
      iconData: Icons.cloud,
    ),
    SkillCardData(
      title: "",
      description: "",
      iconData: Icons.pages_outlined,
    ), //not being used
  ];
  // Key numbers under the hero. Downloads match the CV; the user confirmed
  // 25+ clients and 30+ projects (2026-12-20). "9 apps" is in the hero.
  static List<StatItemData> statItemsData = [
    StatItemData(value: 2.5, decimals: 1, subtitle: "Years of experience"),
    StatItemData(value: 130, suffix: "K+", subtitle: "Combined downloads"),
    StatItemData(value: 25, subtitle: "Clients worldwide"),
    StatItemData(value: 30, subtitle: "Projects completed"),
  ];

  static const List<SocialLink> socialLinks = [
    SocialLink("LinkedIn", AppIcons.linkedin, StringConst.LINKED_IN_URL),
    SocialLink("GitHub", AppIcons.github, StringConst.GITHUB_URL),
    SocialLink("YouTube", AppIcons.youtube, StringConst.YOUTUBE_URL),
  ];

  static const List<FactData> aboutFacts = [
    FactData(Icons.work_outline_rounded,
        "Mid-level Software Engineer at Skyen Solutions"),
    FactData(Icons.location_on_outlined, "Lahore, Pakistan · working remotely"),
    FactData(Icons.school_outlined,
        "BS Computer Science, UMT Lahore (2021–2025)"),
    FactData(Icons.smart_display_outlined,
        "Teaching Flutter & AI on YouTube (@aiwithflutter)"),
  ];

  // "What I do" cards (About section).
  static const List<ServiceData> services = [
    ServiceData(
      icon: Icons.phone_iphone_rounded,
      title: "Cross-platform apps",
      description:
          "Flutter apps for Android and iOS, from architecture and UI to Google Play and App Store release.",
    ),
    ServiceData(
      icon: Icons.auto_awesome_rounded,
      title: "AI-powered features",
      description:
          "AI study and teaching assistants, chat, image editing, and speaking and writing feedback with GPT-4o and Deepgram.",
    ),
    ServiceData(
      icon: Icons.speed_rounded,
      title: "Stability & performance",
      description:
          "Crash and ANR fixes with Dart isolates, memory-leak fixes, error handling, and lazy-loaded ads.",
    ),
    ServiceData(
      icon: Icons.trending_up_rounded,
      title: "Monetization & analytics",
      description:
          "AdMob (5 ad formats), Google & Apple subscriptions, GA4 event tracking, and SKAdNetwork for iOS.",
    ),
    ServiceData(
      icon: Icons.cloud_outlined,
      title: "Backend & APIs",
      description:
          "Firebase, Supabase, and Django REST Framework, plus REST, GraphQL, WebSockets, and payments.",
    ),
    ServiceData(
      icon: Icons.school_outlined,
      title: "Teaching & research",
      description:
          "Dart, Flutter, and AI tutorials on YouTube, and co-author of the pakPOL research paper.",
    ),
  ];

  // Tech stack (Skills section). Same content as the CV's skills list.
  static const List<SkillGroupData> skillGroups = [
    SkillGroupData(
      icon: Icons.phone_android_rounded,
      title: "Mobile",
      skills: [
        "Flutter", "Dart", "BLoC", "Riverpod", "GetX", "Provider",
        "Clean Architecture", "MVVM", "Navigation 2.0", "Responsive UI",
        "Localization", "Google Maps",
      ],
    ),
    SkillGroupData(
      icon: Icons.cloud_outlined,
      title: "Backend & APIs",
      skills: [
        "Firebase Auth", "Firestore", "Cloud Functions", "Remote Config",
        "Supabase", "Django", "Django REST Framework", "REST APIs", "GraphQL",
        "WebSockets",
      ],
    ),
    SkillGroupData(
      icon: Icons.auto_awesome_rounded,
      title: "AI integration",
      skills: [
        "OpenAI GPT-4o", "Deepgram speech-to-text", "AI assistants",
        "AI chat", "AI image editing", "AI speaking & writing scoring",
      ],
    ),
    SkillGroupData(
      icon: Icons.trending_up_rounded,
      title: "Monetization & growth",
      skills: [
        "Google AdMob", "Facebook Audience Network",
        "In-app purchases & subscriptions", "Stripe", "PayPal",
        "GA4 events", "SKAdNetwork (SKAN)", "Store listings",
      ],
    ),
    SkillGroupData(
      icon: Icons.storage_rounded,
      title: "Data & storage",
      skills: [
        "Hive", "SQLite / Sqflite", "SharedPreferences", "MySQL",
        "PostgreSQL",
      ],
    ),
    SkillGroupData(
      icon: Icons.verified_outlined,
      title: "Quality & release",
      skills: [
        "Unit, widget & integration tests", "Crashlytics", "Android Vitals",
        "Flutter DevTools", "Git", "GitHub Actions", "GitLab CI", "Codemagic",
        "Fastlane", "Docker",
      ],
    ),
  ];

  static const List<String> languages = [
    "Dart", "Kotlin", "Swift (iOS basics)", "Java", "C++", "Python",
    "JavaScript",
  ];

  // static List<ProjectCategoryData> projectCategories = [
  //   ProjectCategoryData(title: StringConst.ALL, number: 5, isSelected: true),
  //   ProjectCategoryData(title: StringConst.BRANDING, number: 2),
  //   ProjectCategoryData(title: StringConst.PACKAGING, number: 0),
  //   ProjectCategoryData(title: StringConst.PHOTOGRAPHY, number: 1),
  //   ProjectCategoryData(title: StringConst.WEB_DESIGN, number: 2),
  // ];

  static List<AwardItemData> awards1 = [
    AwardItemData(
      title: StringConst.AWARDS_1,
      icon: Icons.emoji_events,
      iconColor: AppColors.yellow400,
      url: null,
    ),
    AwardItemData(
      title: StringConst.AWARDS_2,
      icon: Icons.description,
      iconColor: AppColors.blue300,
      url: "https://github.com/Hamza3914Munir/Research-paper-pakPOL-",
    ),
    AwardItemData(
      title: StringConst.AWARDS_3,
      icon: AppIcons.youtube,
      iconColor: AppColors.red300,
      url: StringConst.YOUTUBE_URL,
    ),
    AwardItemData(
      title: StringConst.AWARDS_5,
      icon: Icons.store,
      iconColor: AppColors.purple300,
      url: null,
    ),
  ];
  static List<AwardItemData> awards2 = [
    AwardItemData(
      title: StringConst.AWARDS_4,
      icon: Icons.school,
      iconColor: AppColors.green300,
      url: "https://github.com/Hamza3914Munir/Certificates",
    ),
    AwardItemData(
      title: StringConst.AWARDS_6,
      icon: Icons.phone_android,
      iconColor: AppColors.blue400,
      url: "https://github.com/Hamza3914Munir/Certificates",
    ),
    AwardItemData(
      title: StringConst.AWARDS_7,
      icon: Icons.cloud,
      iconColor: AppColors.orange300,
      url: "https://github.com/Hamza3914Munir/Certificates",
    ),
    AwardItemData(
      title: StringConst.AWARDS_8,
      icon: Icons.psychology,
      iconColor: AppColors.pink300,
      url: "https://github.com/Hamza3914Munir/Certificates",
    ),
  ];

  static List<NimBusCardData> nimbusCardData = [
    NimBusCardData(
      title: "Flutter Developer",
      subtitle: "Cross-platform mobile apps",
      leadingIcon: Icons.done,
      trailingIcon: Icons.chevron_right,
    ),
    NimBusCardData(
      title: "Content Creator",
      subtitle: "Teaching on YouTube",
      leadingIcon: Icons.done,
      trailingIcon: Icons.chevron_right,
      circleBgColor: AppColors.yellow100,
    ),
    NimBusCardData(
      title: "Researcher",
      subtitle: "AI/ML & Innovation",
      leadingIcon: Icons.done,
      trailingIcon: Icons.chevron_right,
      leadingIconColor: AppColors.black,
      circleBgColor: AppColors.grey50,
    ),
  ];

  // Live apps on Google Play and the App Store, biggest first.
  // Download numbers and descriptions match the CV.
  static List<ProjectData> liveProjects = [
    ProjectData(
      title: StringConst.PORTFOLIO_11_TITLE,
      category: "VPN & privacy",
      projectCoverUrl: ImagePath.PORTFOLIO_11,
      isLive: true,
      downloads: "65K+ downloads",
      description:
          "One-tap WireGuard VPN with global servers, smart connect, speed test, and IP protection. 40K+ downloads on iOS and 25K+ on Android.",
      smartLinkUrl: "https://fast-vpn-50108.web.app/smartlink",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.skyensolutions.fast.vpn",
      appStoreUrl:
          "https://apps.apple.com/us/app/fast-vpn-proxy-guard/id6791994036",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_12_TITLE,
      category: "AI education",
      projectCoverUrl: ImagePath.PORTFOLIO_12,
      isLive: true,
      downloads: "29K+ downloads",
      description:
          "AI study app for O-Level and exam-board prep with generated notes, MCQs, quizzes, flashcards, and mock exams, guided by the AI assistant Nyla.",
      websiteUrl: "https://www.studiely.com",
      smartLinkUrl: "https://www.studiely.com/smartlink",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.skyensolutions.eduplayce.eduplayce",
      appStoreUrl:
          "https://apps.apple.com/us/app/studiely-your-ai-study-buddy/id6758246110",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_2_TITLE,
      category: "AI storytelling",
      projectCoverUrl: ImagePath.PORTFOLIO_2,
      isLive: true,
      downloads: "20K+ downloads",
      description:
          "Turns photos into AI-generated stories in minutes across multiple art styles.",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=ai.story.generator.imagetostory.textostory&pcampaignid=web_share",
      appStoreUrl:
          "https://apps.apple.com/us/app/stora-ai-image-to-story/id6505105590",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_13_TITLE,
      category: "AI for teachers",
      projectCoverUrl: ImagePath.PORTFOLIO_13,
      isLive: true,
      downloads: "15K+ downloads",
      description:
          "Teacher app with a 4-step workflow (Plan, Present, Assess, Teach). The AI assistant Ayla builds lesson plans, slides, and assessments in minutes.",
      websiteUrl: "https://makemylesson.app",
      websiteLabel: "Web app",
      smartLinkUrl: "https://makemylesson.app/smartlink",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.skyensolutions.makemylesson.make_my_lesson",
      appStoreUrl:
          "https://apps.apple.com/us/app/make-my-lesson-one-tap-done/id6762620632",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_16_TITLE,
      category: "AI assistant",
      projectCoverUrl: ImagePath.PORTFOLIO_16,
      isLive: true,
      downloads: "600+ users",
      description:
          "All-in-one AI assistant with smart chat, multilingual voice-to-text messaging, and AI image editing. 500+ Android and 100+ iOS users.",
      smartLinkUrl: "https://zyna-ai.web.app/smartlink",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.skyensolutions.zyna.ai.chat.edit.create",
      appStoreUrl:
          "https://apps.apple.com/us/app/zyna-ai-chat-edit-create/id6779270527",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_14_TITLE,
      category: "AI education · new",
      projectCoverUrl: ImagePath.PORTFOLIO_14,
      isLive: true,
      downloads: "600+ downloads",
      description:
          "Turns pasted text, a photo, a PDF, or a topic into a print-ready worksheet with an answer key. Built with Flutter and Supabase, with PDF and DOCX export.",
      smartLinkUrl: "https://worksheeta-e7f0f.web.app/smartlink",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.skyensolution.worksheeta.worksheeta_app",
      appStoreUrl:
          "https://apps.apple.com/us/app/worksheeta-ai-worksheet-maker/id6824430097",
    ),
    // Launched on both stores on 22 Dec 2026.
    ProjectData(
      title: StringConst.PORTFOLIO_15_TITLE,
      category: "AI English test prep · new",
      projectCoverUrl: ImagePath.PORTFOLIO_15,
      isLive: true,
      downloads: "Launched Dec 2026",
      description:
          "PTE and IELTS prep app with a placement test, a daily study plan, AI-scored speaking and writing, and timed mock tests. Built with Flutter, Firebase Cloud Functions, OpenAI, and Deepgram.",
      websiteUrl: "https://linguatude.com",
      smartLinkUrl: "https://linguatude-7f28f.web.app/smartlink",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.skyensystems.linguatude",
      appStoreUrl:
          "https://apps.apple.com/us/app/linguatude-pte-ielts-prep/id6839592785",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_4_TITLE,
      category: "E-commerce · customer app",
      projectCoverUrl: ImagePath.PORTFOLIO_4,
      isLive: true,
      description:
          "One-tap ordering from local vendors, supermarkets, and restaurants, with cart, search, and live order tracking.",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.pgmart.pgmart&pcampaignid=web_share",
      appStoreUrl:
          "https://apps.apple.com/us/app/pgmart-ultimate-shopping/id6744250973",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_1_TITLE,
      category: "E-commerce · seller app",
      projectCoverUrl: ImagePath.PORTFOLIO_1,
      isLive: true,
      description:
          "Lets sellers manage products, orders, and store operations in one place, with real-time inventory and analytics.",
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.pgmartseller.pgmartseller&pcampaignid=web_share",
      appStoreUrl:
          "https://apps.apple.com/us/app/pgmart-seller-sell-online/id6744322265",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_3_TITLE,
      category: "Productivity",
      projectCoverUrl: ImagePath.PORTFOLIO_3,
      isLive: true,
      description:
          "Track daily habits, routines, and counters with quick check-offs.",
      appStoreUrl:
          "https://apps.apple.com/us/app/simple-habit-tracker-pro/id6743019181",
    ),
  ];

  // Apps in testing (shown with a status) and other (unpublished) projects.
  // Linguatude moved to liveProjects when it launched (Dec 2026).
  static List<ProjectData> offlineProjects = [
    ProjectData(
      title: StringConst.PORTFOLIO_5_TITLE.trim(),
      category: "Islamic app",
      projectCoverUrl: ImagePath.PORTFOLIO_5,
      description:
          "Flutter and Firebase app with prayer and Jamaat times for mosques, mosque search, favourites, and notifications when times change.",
      githubUrl:
          "https://github.com/Hamza3914Munir/Prayer-Jammat-Timings-User-App-",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_10_TITLE,
      category: "Health & medical",
      projectCoverUrl: ImagePath.PORTFOLIO_10,
      description:
          "Blood donation app for posting blood requests by blood group and tracking request history.",
      githubUrl: "https://github.com/Hamza3914Munir/Blood-Bridge",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_9_TITLE,
      category: "IoT app",
      projectCoverUrl: ImagePath.PORTFOLIO_9,
      description:
          "Controls an air conditioner remotely through the Ventia IoT device. Built with Flutter, GetX, and an IoT SDK.",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_6_TITLE,
      category: "IoT dashboard",
      projectCoverUrl: ImagePath.PORTFOLIO_6,
      description:
          "Electric car dashboard built with GetX, with an animated car view, climate control, and a charging progress ring.",
      githubUrl:
          "https://github.com/Hamza3914Munir/Tesla-Charging-Car-Dashboard",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_7_TITLE,
      category: "Fintech",
      projectCoverUrl: ImagePath.PORTFOLIO_7,
      description:
          "Expense tracker with a balance overview, categorised transactions, and spending charts.",
      githubUrl:
          "https://github.com/Hamza3914Munir/AI-Budget-Tracker-App/tree/master",
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_8_TITLE,
      category: "Banking",
      projectCoverUrl: ImagePath.PORTFOLIO_8,
      description: "Banking app UI with 15+ screens.",
      githubUrl:
          "https://github.com/Hamza3914Munir/Duesify-Banking-App/tree/master",
    ),
  ];

  // Legacy projects (kept for backward compatibility if needed)
  static List<ProjectData> allProjects = [
    ProjectData(
      title: StringConst.PORTFOLIO_1_TITLE,
      category: StringConst.BRANDING,
      projectCoverUrl: ImagePath.PORTFOLIO_1,
      width: 0.5,
      mobileHeight: 0.3,
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_2_TITLE,
      category: StringConst.BRANDING,
      projectCoverUrl: ImagePath.PORTFOLIO_2,
      width: 0.225,
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_4_TITLE,
      category: StringConst.PHOTOGRAPHY,
      projectCoverUrl: ImagePath.PORTFOLIO_4,
      width: 0.2375,
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_5_TITLE,
      category: StringConst.WEB_DESIGN,
      projectCoverUrl: ImagePath.PORTFOLIO_5,
      width: 0.2375,
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_6_TITLE,
      category: StringConst.WEB_DESIGN,
      projectCoverUrl: ImagePath.PORTFOLIO_6,
      width: 0.475,
      mobileHeight: 0.3,
    ),
  ];
  static List<ProjectData> branding = [
    ProjectData(
      title: StringConst.PORTFOLIO_1_TITLE,
      category: StringConst.BRANDING,
      projectCoverUrl: ImagePath.PORTFOLIO_1,
      width: 0.5,
      mobileHeight: 0.3,
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_2_TITLE,
      category: StringConst.BRANDING,
      projectCoverUrl: ImagePath.PORTFOLIO_2,
      width: 0.225,
    ),
  ];
  static List<ProjectData> packaging = [];
  static List<ProjectData> photograhy = [
    ProjectData(
      title: StringConst.PORTFOLIO_4_TITLE,
      category: StringConst.PHOTOGRAPHY,
      projectCoverUrl: ImagePath.PORTFOLIO_4,
      width: 0.2375,
    ),
  ];
  static List<ProjectData> webDesign = [
    ProjectData(
      title: StringConst.PORTFOLIO_5_TITLE,
      category: StringConst.WEB_DESIGN,
      projectCoverUrl: ImagePath.PORTFOLIO_5,
      width: 0.2375,
    ),
    ProjectData(
      title: StringConst.PORTFOLIO_6_TITLE,
      category: StringConst.WEB_DESIGN,
      projectCoverUrl: ImagePath.PORTFOLIO_6,
      width: 0.475,
      mobileHeight: 0.3,
    ),
  ];

  static List<WorkExperienceData> workExperienceData = [
    WorkExperienceData(
      company: "Skyen Solutions · Saudi Arabia (Remote)",
      position: "Mid-level Software Engineer",
      duration: "Sep 2025 – Present",
      icon: Icons.work,
      responsibilities: [
        "Shipped 6 Flutter apps on Play Store and App Store, end to end through release: Fast Proxy Guard VPN (65K+ downloads), Studiely (29K+), Make My Lesson (15K+), Zyna AI, Worksheeta, and Linguatude.",
        "Supported the marketing team from the app side with GA4 event tracking and SKAdNetwork (SKAN) setup for iOS ad attribution, and managed store listings on Google Play and the App Store.",
        "Brought Fast Proxy Guard VPN and Studiely to a 0% user-perceived crash rate on Android (Google Play vitals, Dec 2026) and fixed crash issues in Make My Lesson.",
        "Cut ANR rates in VPN, Studiely, and Make My Lesson to 0–0.32%, below Google Play's 0.47% limit, using Dart isolates, memory leak fixes, error handling, and lazy-loaded ads.",
        "Monetized apps with 5 AdMob formats plus Google & Apple subscriptions, reaching a 93.9% ad match rate on the VPN app.",
        "Built AI assistants (Nyla, Ayla, Zyna) and AI speaking and writing scoring for Linguatude, a PTE and IELTS prep app launched on both stores in Dec 2026.",
      ],
    ),
    WorkExperienceData(
      company: "IIFA Tech · Lahore (On-site)",
      position: "Software Engineer",
      duration: "Apr 2025 – Aug 2025",
      icon: Icons.work,
      responsibilities: [
        "Integrated advanced payment solutions, including crypto wallets, NFT-based transactions, and blockchain-based payment flows across multiple apps.",
        "Implemented AI and ML features—such as recommendation systems, predictive analytics, and automation tools—to enhance app functionality and user experience.",
        "Integrated in-app advertising frameworks and optimized ad placements to improve revenue performance without disrupting UX.",
      ],
    ),
    WorkExperienceData(
      company: "IIFA Tech · Lahore (On-site)",
      position: "Associate Flutter Developer",
      duration: "Nov 2024 – Apr 2025",
      icon: Icons.work,
      responsibilities: [
        "Worked with a team of Flutter developers to build and maintain scalable apps using BLoC",
        "Collaborated in refining the CI/CD workflow and reducing manual testing overhead",
        "Participated in code reviews and supported junior team members in debugging common issues",
      ],
    ),
    WorkExperienceData(
      company: "Sixer.co · Lahore (Part-time, Hybrid)",
      position: "Flutter Developer",
      duration: "Dec 2023 – Oct 2024",
      icon: Icons.phone_android,
      responsibilities: [
        "Helped port a legacy system to Flutter Web with responsive layouts",
        "Used Dart isolates to manage local processes for smoother backend interactions",
        "Optimized app performance and load times across multiple screen sizes",
      ],
    ),
    WorkExperienceData(
      company: "ZAM Studios · Remote",
      position: "Remote Flutter Intern Leader",
      duration: "Sep 2023 – Nov 2023",
      icon: Icons.group,
      responsibilities: [
        "Led a team of interns to deliver a Firebase-integrated mobile app with simple AI-powered insights",
        "Managed code reviews and guided interns on Flutter fundamentals and state management",
      ],
    ),
    WorkExperienceData(
      company: "IIFA Tech · Lahore",
      position: "Flutter Developer Intern",
      duration: "Jul 2023 – Aug 2023",
      icon: Icons.school,
      responsibilities: [
        "Developed responsive UI screens from Figma designs",
        "Worked on Firebase CRUD operations and implemented reusable UI components",
      ],
    ),
  ];

  static List<EducationData> educationData = [
    EducationData(
      degree: "Bachelor of Science in Computer Science",
      institution: "University of Management and Technology (UMT), Lahore",
      duration: "2021–2025",
      icon: Icons.school,
    ),
    EducationData(
      degree: "Intermediate (F.Sc. Pre-Engineering)",
      institution: "Divisional Higher Secondary School, M. Garh",
      duration: "2018–2020",
      specialization: "D.G. Khan Board",
      icon: Icons.book,
    ),
    EducationData(
      degree: "Matriculation (Science Group)",
      institution: "Sardar Kauray Khan Public Higher Secondary School, M. Garh",
      duration: "2015–2017",
      specialization: "D.G. Khan Board",
      icon: Icons.menu_book,
    ),
    // The UMT Flutter certificate is listed under Certificates.
  ];
}
