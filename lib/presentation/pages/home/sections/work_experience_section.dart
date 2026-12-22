import 'package:flutter/material.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/values/values.dart';

/// Work history as a vertical timeline.
class WorkExperienceSection extends StatelessWidget {
  const WorkExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = Data.workExperienceData;
    final wide = context.screenWidth >= 900;

    return PageSection(
      color: AppColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: StringConst.WORK_EXPERIENCE,
              title: StringConst.EXPERIENCE_TITLE,
              subtitle: StringConst.EXPERIENCE_DESC,
            ),
          ),
          const SizedBox(height: 48),
          for (var i = 0; i < items.length; i++)
            Reveal(
              child: _TimelineEntry(
                item: items[i],
                isFirst: i == 0,
                isLast: i == items.length - 1,
                wide: wide,
              ),
            ),
        ],
      ),
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({
    required this.item,
    required this.isFirst,
    required this.isLast,
    required this.wide,
  });

  final WorkExperienceData item;
  final bool isFirst;
  final bool isLast;
  final bool wide;

  bool get _current => item.duration.contains('Present');

  @override
  Widget build(BuildContext context) {
    final card = Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 22),
      child: HoverCard(
        padding: EdgeInsets.all(wide ? 26 : 20),
        child: _EntryContent(item: item, current: _current, showDate: !wide),
      ),
    );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (wide)
            SizedBox(
              width: 180,
              child: Padding(
                padding: const EdgeInsets.only(top: 26, right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      item.duration,
                      textAlign: TextAlign.end,
                      style: AppText.label(size: 14.5),
                    ),
                    if (_current) ...[
                      const SizedBox(height: 8),
                      const _CurrentBadge(),
                    ],
                  ],
                ),
              ),
            ),
          _Rail(isFirst: isFirst, isLast: isLast, current: _current),
          Expanded(child: card),
        ],
      ),
    );
  }
}

class _Rail extends StatelessWidget {
  const _Rail({
    required this.isFirst,
    required this.isLast,
    required this.current,
  });

  final bool isFirst;
  final bool isLast;
  final bool current;

  static const double _dotTop = 28;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      child: Stack(
        children: [
          Positioned(
            left: 21,
            width: 2,
            top: isFirst ? _dotTop : 0,
            bottom: isLast ? null : 0,
            height: isLast ? _dotTop : null,
            child: const ColoredBox(color: AppColors.border),
          ),
          Positioned(
            left: 14,
            top: _dotTop - 8,
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: current ? AppColors.brand : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.brand, width: 3),
                boxShadow: current
                    ? [
                        BoxShadow(
                          color: AppColors.brand.withValues(alpha: 0.25),
                          blurRadius: 0,
                          spreadRadius: 5,
                        ),
                      ]
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrentBadge extends StatelessWidget {
  const _CurrentBadge();

  @override
  Widget build(BuildContext context) {
    return const TagChip(
      'Current',
      foreground: AppColors.success,
      background: AppColors.successSoft,
    );
  }
}

class _EntryContent extends StatelessWidget {
  const _EntryContent({
    required this.item,
    required this.current,
    required this.showDate,
  });

  final WorkExperienceData item;
  final bool current;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.position, style: AppText.h3(size: 19)),
        const SizedBox(height: 6),
        Text(
          item.company,
          style: AppText.label(color: AppColors.brand, size: 15),
        ),
        if (showDate) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: AppColors.muted,
                  ),
                  const SizedBox(width: 6),
                  Text(item.duration, style: AppText.small()),
                ],
              ),
              if (current) const _CurrentBadge(),
            ],
          ),
        ],
        const SizedBox(height: 16),
        for (final line in item.responsibilities)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.brand,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(line, style: AppText.body(size: 15))),
              ],
            ),
          ),
      ],
    );
  }
}
