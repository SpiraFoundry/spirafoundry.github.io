/// Centralized site copy, projects, creator profiles, and navigation
/// for Spira Foundry.
library;

enum ProjectCategory {
  all('All Projects'),
  gaming('Gaming'),
  cloud('Cloud Tooling');

  const ProjectCategory(this.label);
  final String label;
}

class NavRouteItem {
  const NavRouteItem({
    required this.label,
    required this.path,
  });

  final String label;
  final String path;
}

class ProjectSlide {
  const ProjectSlide({
    required this.tag,
    required this.title,
    this.captionTitle,
    required this.description,
    required this.features,
    this.imageSrc,
  });

  final String tag;
  final String title;
  final String? captionTitle;
  final String description;
  final List<String> features;
  final String? imageSrc;
}

class ProjectEntry {
  const ProjectEntry({
    required this.name,
    required this.slug,
    required this.statusLabel,
    this.statusBadgeClass = 'status-badge--active',
    required this.icon,
    this.iconImageSrc,
    required this.description,
    required this.tags,
    required this.repoUrl,
    this.storeUrl,
    this.storeLabel = 'Microsoft Store',
    this.initialReleaseDate,
    required this.categories,
    this.detailsPath = '/projects',
    this.supportEmail,
    this.privacyPolicyPath,
    this.termsOfUsePath,
    this.disclaimer,
    this.slides = const [],
  });

  final String name;
  final String slug;
  final String statusLabel;
  final String statusBadgeClass;
  final String icon;
  final String? iconImageSrc;
  final String description;
  final List<String> tags;
  final String repoUrl;
  final String? storeUrl;
  final String storeLabel;
  final String? initialReleaseDate;
  final List<ProjectCategory> categories;
  final String detailsPath;
  final String? supportEmail;
  final String? privacyPolicyPath;
  final String? termsOfUsePath;
  final String? disclaimer;
  final List<ProjectSlide> slides;
}

class FounderEntry {
  const FounderEntry({
    required this.name,
    required this.initials,
    required this.role,
    required this.summary,
    required this.githubUrl,
    required this.accentCyan,
    this.avatarUrl,
  });

  final String name;
  final String initials;
  final String role;
  final String summary;
  final String githubUrl;
  final bool accentCyan;
  final String? avatarUrl;
}

abstract final class SiteContent {
  static const orgName = 'Spira Foundry';
  static const orgLogoSrc = 'images/spira-foundry-logos/sf-svg-6.svg';
  static const orgGithubUrl = 'https://github.com/SpiraFoundry';
  static const cainsCodexSupportEmail = 'spirafoundry.support+cainscodex@gmail.com';

  static const navRoutes = [
    NavRouteItem(label: 'Home', path: '/'),
    NavRouteItem(label: 'Projects', path: '/projects'),
  ];

  // About Spira Foundry (Hero)
  static const heroTitle = 'Spira Foundry';
  static const heroSubtitle =
      'An independent software duo building focused, lightweight tools and applications with clean interfaces and thoughtful design.';

  static const aboutSpiraTitle = 'About Spira Foundry';
  static const aboutSpiraBody =
      'Spira Foundry is a small software duo: two friends who love building projects together. We focus on crafting clean, performant, and delightful utility applications.';

  // Projects Section
  static const projectsHeading = 'Published Projects';
  static const projectsDescription = 'Apps and utilities we are building together.';

  static const projects = [
    ProjectEntry(
      name: "Cain's Codex",
      slug: 'spira-foundry/cains-codex',
      statusLabel: 'Live',
      statusBadgeClass: 'status-badge--active',
      icon: 'auto_awesome',
      iconImageSrc: 'images/cains-codex-logo/cains-codex-icon.png',
      description: 'An offline-first D2R companion with rune tracking capabilities.',
      tags: ['Flutter', 'Offline-First', 'Windows'],
      repoUrl: orgGithubUrl,
      storeUrl: 'https://apps.microsoft.com/detail/9nj11rbpbjh7?ocid=webpdpshare',
      initialReleaseDate: 'November 22, 2026',
      categories: [ProjectCategory.all, ProjectCategory.gaming],
      detailsPath: '/projects',
      supportEmail: cainsCodexSupportEmail,
      privacyPolicyPath: '/cains-codex/privacy-policy',
      termsOfUsePath: '/cains-codex/terms-of-use',
      disclaimer: "Copyright © 2026 Adam M. All Rights Reserved. Cain's Codex is an unofficial fan-made companion application and is not affiliated with, endorsed, or sponsored by Blizzard Entertainment, Inc. Diablo II and Diablo II: Resurrected are trademarks or registered trademarks of Blizzard Entertainment, Inc.",
      slides: [
        ProjectSlide(
          imageSrc: 'images/cains-codex-screenshots/Screenshot-1.png',
          tag: 'SCREENSHOT 01 // PROGRESS DASHBOARD',
          title: 'Progress Dashboard & Health Globe',
          description: 'Track all runewords with an ARPG-style health globe progress indicator, collapsible category breakdowns, and interactive completion badges that deduct required runes straight from your stash.',
          features: [
            'ARPG-style health globe progress indicator with overall completion percentage',
            'Collapsible Armor, Helms, Weapons, and Shields category checklists',
            'Interactive completion badges that deduct required runes from your stash',
          ],
        ),
        ProjectSlide(
          imageSrc: 'images/cains-codex-screenshots/Screenshot-2.png',
          tag: 'SCREENSHOT 02 // RUNE STASH & ENGINE',
          title: 'Rune Stash & Craftability Engine',
          description:
              'Track your rune stash with real-time runeword craftability and optional Horadric Cube simulation.',
          features: [
            '33-rune El–Zod grid: hover/long-press tooltips, tap +1, right-click -1, or 0–99 entry',
            'Instant Craftable, Within Reach, and Out of Reach status',
            'Optional Cube Up simulation & filters by category, sockets, tier, and mode',
          ],
        ),
        ProjectSlide(
          imageSrc: 'images/cains-codex-screenshots/Screenshot-3.png',
          tag: 'SCREENSHOT 03 // WISHLIST & SHOPPING',
          title: 'Wishlist & Rune Deficit Aggregation',
          description: 'Star target runewords to aggregate needed, owned, cubed, and deficit rune totals across multiple planned builds, spotlighting overlapping rune bottlenecks.',
          features: [
            'Star target runewords to aggregate Needed, Owned, Cubed, and Deficit counts',
            'Detects overlapping rune bottlenecks across multiple wishlisted targets',
            'Auto-saved locally on device',
          ],
        ),
        ProjectSlide(
          imageSrc: 'images/cains-codex-screenshots/Screenshot-4.png',
          tag: 'SCREENSHOT 04 // SMART PLANNER',
          title: 'Smart Planner & Required Cubing Checklist',
          description: 'Follow a step-by-step Required Cubing Checklist grouped into direct builds, low-tier cubing, and high-tier cubing alongside ready-to-craft recommendations.',
          features: [
            'Step-by-step Required Cubing Checklist: direct builds, low-tier, and high-tier steps',
            'Socket-by-socket status indicators showing owned, cubed, or missing runes',
            'Surfaces Budget through Luxury tier recipes craftable from your current stash',
          ],
        ),
        ProjectSlide(
          imageSrc: 'images/cains-codex-screenshots/Screenshot-5.png',
          tag: 'SCREENSHOT 05 // OFFLINE SEARCH',
          title: 'Offline Runeword & Modifier Search',
          description: 'Search all runewords offline by runeword name, individual rune, contiguous rune sequence, or magic attribute and modifier keywords.',
          features: [
            'Instant search by name, rune, contiguous rune sequence (e.g. jahithber), or modifier',
            'Offline database',
            'Direct drill-down into dedicated runeword detail views',
          ],
        ),
        ProjectSlide(
          imageSrc: 'images/cains-codex-screenshots/Screenshot-6.png',
          tag: 'SCREENSHOT 06 // DETAIL INSPECTOR',
          title: 'Runeword Detail View',
          description:
              'Inspect dedicated runeword views showing eligible base items and providing the runeword attributes.',
          features: [
            'Clear runeword detail layout',
            'Socket-by-socket owned, cubed, and missing rune recipe breakdown',
            'Provides the runeword attributes and socket base types',
          ],
        ),
        ProjectSlide(
          imageSrc: 'images/cains-codex-screenshots/Screenshot-7.png',
          tag: 'SCREENSHOT 07 // THEMES & ERGONOMICS',
          title: 'Codex & Classic Themes + Shortcuts Guide',
          description: 'Switch between Codex and Classic themes, customize shortcuts, and open the in-app guide.',
          features: [
            'Selectable Codex (dark charcoal/ember) & Classic (procedural granite bevel) themes',
            'Responsive navigation layout that adapts cleanly to any window size',
            'Customizable keyboard shortcuts & in-app guide (F1, Ctrl + /)',
          ],
        ),
      ],
    ),
  ];

  // About Us Section
  static const aboutUsHeading = 'About';
  static const aboutUsDescription = 'Two friends building thoughtful, lightweight software together.';

  static const founders = [
    FounderEntry(
      name: 'Adam Moas',
      initials: 'AM',
      role: 'Co-Creator & Engineer',
      summary: 'Engineer with a background in quality engineering, performance and deployment testing, UI frontend and backend automation, microservices, and cloud infrastructure. Enjoys building developer tooling and lightweight utilities with clean, responsive interfaces.',
      githubUrl: orgGithubUrl,
      accentCyan: true,
    ),
    FounderEntry(
      name: 'Dale Smith',
      initials: 'DS',
      role: 'Co-Creator & Scientist',
      summary: 'Scientist and educator with a background in academia. Bringing experience from mathematics and physics to the tech industry. Passionate about optimising algorithms and exploring novel solutions to problems.',
      githubUrl: orgGithubUrl,
      accentCyan: false,
    ),
  ];

  // Footer
  static const footerTagline = 'Independent Software Duo';

  static List<ProjectEntry> projectsForCategory(ProjectCategory category) {
    return projects.where((project) => project.categories.contains(category)).toList(growable: false);
  }
}
