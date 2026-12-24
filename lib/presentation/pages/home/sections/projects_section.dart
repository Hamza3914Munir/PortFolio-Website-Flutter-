import 'package:flutter/material.dart';
import 'package:nimbus/presentation/widgets/project_item.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/utils/functions.dart';
import 'package:nimbus/values/values.dart';

/// Published apps first, then apps in testing and other projects.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.screenWidth;
    final columns = width >= 1100 ? 3 : (width >= 700 ? 2 : 1);
    final live = Data.liveProjects;
    final testing = Data.offlineProjects.where((p) => p.status != null).toList();
    final others = Data.offlineProjects.where((p) => p.status == null).toList();

    return PageSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: StringConst.PROJECTS,
              title: StringConst.PROJECTS_TITLE,
              subtitle: StringConst.PROJECTS_SUBTITLE,
            ),
          ),
          const SizedBox(height: 44),
          EqualHeightGrid(
            columns: columns,
            spacing: 24,
            runSpacing: 24,
            children: [
              for (var i = 0; i < live.length; i++)
                Reveal(
                  delay: Duration(milliseconds: 80 * (i % columns)),
                  child: _ProjectCard(live[i]),
                ),
            ],
          ),
          const SizedBox(height: 80),
          Reveal(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  StringConst.MORE_PROJECTS_TITLE,
                  style: AppText.h3(size: context.isMobile ? 24 : 28),
                ),
                const SizedBox(height: 8),
                Text(StringConst.MORE_PROJECTS_DESC, style: AppText.body()),
              ],
            ),
          ),
          const SizedBox(height: 28),
          for (final project in testing) ...[
            Reveal(child: _FeaturedProjectCard(project)),
            const SizedBox(height: 24),
          ],
          EqualHeightGrid(
            columns: columns,
            spacing: 24,
            runSpacing: 24,
            children: [
              for (var i = 0; i < others.length; i++)
                Reveal(
                  delay: Duration(milliseconds: 80 * (i % columns)),
                  child: _ProjectCard(others[i], compact: true),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

List<Widget> _projectLinks(ProjectData project) {
  String? present(String? url) => (url ?? '').isEmpty ? null : url;
  final playStore = present(project.playStoreUrl);
  final appStore = present(project.appStoreUrl);
  final github = present(project.githubUrl);
  var website = present(project.websiteUrl);
  var smartLink = present(project.smartLinkUrl);
  // A smart link left in websiteUrl is shown as a smart link, not a website.
  if (website != null && website.contains('smartlink')) {
    smartLink ??= website;
    website = null;
  }
  return [
    if (playStore != null)
      LinkPill(
        icon: AppIcons.googlePlay,
        label: 'Google Play',
        onPressed: () => openUrlLink(playStore),
      ),
    if (appStore != null)
      LinkPill(
        icon: AppIcons.appStore,
        label: 'App Store',
        onPressed: () => openUrlLink(appStore),
      ),
    if (smartLink != null)
      LinkPill(
        icon: Icons.install_mobile_rounded,
        label: 'Get the app',
        onPressed: () => openUrlLink(smartLink!),
      ),
    if (website != null)
      LinkPill(
        icon: AppIcons.globe,
        label: project.websiteLabel,
        onPressed: () => openUrlLink(website!),
      ),
    if (github != null)
      LinkPill(
        icon: AppIcons.github,
        label: 'Source code',
        onPressed: () => openUrlLink(github),
      ),
  ];
}

class _Cover extends StatelessWidget {
  const _Cover(this.project);

  final ProjectData project;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            project.projectCoverUrl,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.medium,
            semanticLabel: '${project.title} screenshots',
          ),
          if (project.downloads != null)
            Positioned(
              left: 12,
              top: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: AppShadow.card,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      // A new app shows its launch date instead of a count.
                      project.downloads!.startsWith('Launched')
                          ? Icons.rocket_launch_rounded
                          : Icons.download_rounded,
                      size: 14,
                      color: AppColors.brand,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      project.downloads!,
                      style: AppText.chip(color: AppColors.ink),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard(this.project, {this.compact = false});

  final ProjectData project;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final links = _projectLinks(project);
    final pad = compact ? 18.0 : 22.0;
    return HoverCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Cover(project),
          Padding(
            padding: EdgeInsets.fromLTRB(pad, pad, pad, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.category.toUpperCase(),
                  style: AppText.eyebrow().copyWith(
                    fontSize: 11.5,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  project.title,
                  style: AppText.h3(size: compact ? 17 : 19),
                ),
                if (project.description != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    project.description!,
                    style: AppText.body(size: compact ? 14 : 14.5),
                  ),
                ],
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.fromLTRB(pad, 18, pad, pad),
            child: links.isEmpty
                ? Text(
                    'Private client project',
                    style: AppText.small(weight: FontWeight.w400),
                  )
                : Wrap(spacing: 8, runSpacing: 8, children: links),
          ),
        ],
      ),
    );
  }
}

/// Wide card for an app that is close to launch.
class _FeaturedProjectCard extends StatelessWidget {
  const _FeaturedProjectCard(this.project);

  final ProjectData project;

  @override
  Widget build(BuildContext context) {
    final wide = context.screenWidth >= 860;
    final details = Padding(
      padding: EdgeInsets.all(wide ? 32 : 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          TagChip(
            project.status!,
            icon: Icons.science_outlined,
            foreground: AppColors.warning,
            background: AppColors.warningSoft,
          ),
          const SizedBox(height: 16),
          Text(project.title, style: AppText.h3(size: wide ? 24 : 20)),
          const SizedBox(height: 6),
          Text(
            project.category,
            style: AppText.label(color: AppColors.brand, size: 14.5),
          ),
          if (project.description != null) ...[
            const SizedBox(height: 12),
            Text(project.description!, style: AppText.body()),
          ],
          const SizedBox(height: 20),
          Wrap(spacing: 8, runSpacing: 8, children: _projectLinks(project)),
        ],
      ),
    );

    return HoverCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: wide
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 11, child: _Cover(project)),
                  Expanded(
                    flex: 10,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: details,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [_Cover(project), details],
            ),
    );
  }
}
