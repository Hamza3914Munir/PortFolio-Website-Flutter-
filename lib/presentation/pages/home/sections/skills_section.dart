import 'package:flutter/material.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/values/values.dart';

/// Tech stack, grouped by what each tool is used for.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.screenWidth;
    final columns = width >= Breakpoints.tablet ? 3 : (width >= 640 ? 2 : 1);
    final groups = Data.skillGroups;

    return PageSection(
      color: AppColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: StringConst.SKILLS,
              title: StringConst.SKILLS_SECTION_TITLE,
              subtitle: StringConst.SKILLS_SECTION_DESC,
            ),
          ),
          const SizedBox(height: 44),
          EqualHeightGrid(
            columns: columns,
            children: [
              for (var i = 0; i < groups.length; i++)
                Reveal(
                  delay: Duration(milliseconds: 70 * (i % columns)),
                  child: _SkillGroupCard(groups[i]),
                ),
            ],
          ),
          const SizedBox(height: 24),
          Reveal(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Text('Languages', style: AppText.label(size: 15)),
                ),
                for (final language in Data.languages)
                  TagChip(
                    language,
                    foreground: AppColors.ink,
                    background: Colors.white,
                    borderColor: AppColors.border,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillGroupCard extends StatelessWidget {
  const _SkillGroupCard(this.group);

  final SkillGroupData group;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconTile(group.icon, size: 42),
              const SizedBox(width: 14),
              Expanded(
                child: Text(group.title, style: AppText.h3(size: 17.5)),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skill in group.skills)
                TagChip(
                  skill,
                  foreground: AppColors.ink,
                  background: AppColors.surface,
                  borderColor: AppColors.border,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
