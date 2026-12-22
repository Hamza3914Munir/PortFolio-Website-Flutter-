import 'package:flutter/material.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/utils/functions.dart';
import 'package:nimbus/values/values.dart';

/// Education on one side; achievements and certificates on the other.
class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = context.screenWidth >= 980;

    final education = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ColumnTitle(StringConst.EDUCATION, icon: Icons.school_outlined),
        for (final item in Data.educationData)
          Reveal(child: _EducationCard(item)),
      ],
    );

    final achievements = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ColumnTitle(
          StringConst.AWARDS_TYPE_TITLE_1,
          icon: Icons.emoji_events_outlined,
        ),
        for (final award in Data.awards1) Reveal(child: _AwardRow(award)),
        const SizedBox(height: 26),
        _ColumnTitle(
          StringConst.AWARDS_TYPE_TITLE_2,
          icon: Icons.workspace_premium_outlined,
        ),
        for (final award in Data.awards2) Reveal(child: _AwardRow(award)),
      ],
    );

    return PageSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: StringConst.EDUCATION,
              title: StringConst.EDUCATION_TITLE,
            ),
          ),
          const SizedBox(height: 44),
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: education),
                const SizedBox(width: 40),
                Expanded(child: achievements),
              ],
            )
          else ...[
            education,
            const SizedBox(height: 36),
            achievements,
          ],
        ],
      ),
    );
  }
}

class _ColumnTitle extends StatelessWidget {
  const _ColumnTitle(this.text, {required this.icon});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.brand),
          const SizedBox(width: 10),
          Text(text, style: AppText.h3(size: 20)),
        ],
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard(this.item);

  final EducationData item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: HoverCard(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconTile(item.icon, size: 44),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.degree, style: AppText.h3(size: 16.5)),
                  const SizedBox(height: 4),
                  Text(item.institution, style: AppText.body(size: 14.5)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TagChip(item.duration),
                      if (item.specialization != null)
                        Text(item.specialization!, style: AppText.small()),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AwardRow extends StatelessWidget {
  const _AwardRow(this.award);

  final AwardItemData award;

  @override
  Widget build(BuildContext context) {
    final url = award.url;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: HoverCard(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        radius: 16,
        onTap: url == null ? null : () => openUrlLink(url),
        child: Row(
          children: [
            IconTile(award.icon, size: 38),
            const SizedBox(width: 14),
            Expanded(child: Text(award.title, style: AppText.label(size: 15))),
            if (url != null) ...[
              const SizedBox(width: 10),
              const Icon(
                Icons.arrow_outward_rounded,
                size: 18,
                color: AppColors.muted,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
