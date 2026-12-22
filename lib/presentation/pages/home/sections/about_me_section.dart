import 'package:flutter/material.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/values/values.dart';

/// Who I am, quick facts, and what I do.
class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.screenWidth;
    final wide = width >= Breakpoints.tablet;

    final intro = Reveal(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: 'About me',
            title: StringConst.ABOUT_TITLE,
          ),
          const SizedBox(height: 22),
          Text(StringConst.ABOUT_P1, style: AppText.bodyLg()),
          const SizedBox(height: 14),
          Text(StringConst.ABOUT_P2, style: AppText.bodyLg()),
          const SizedBox(height: 28),
          for (final fact in Data.aboutFacts) _FactRow(fact),
        ],
      ),
    );

    final services = _ServicesGrid(columns: width >= 700 ? 2 : 1);

    return PageSection(
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: intro),
                const SizedBox(width: 56),
                Expanded(flex: 7, child: services),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [intro, const SizedBox(height: 44), services],
            ),
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow(this.fact);

  final FactData fact;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          IconTile(fact.icon, size: 36),
          const SizedBox(width: 14),
          Expanded(child: Text(fact.text, style: AppText.label(size: 15))),
        ],
      ),
    );
  }
}

class _ServicesGrid extends StatelessWidget {
  const _ServicesGrid({required this.columns});

  final int columns;

  @override
  Widget build(BuildContext context) {
    final services = Data.services;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(StringConst.WHAT_I_DO, style: AppText.h3(size: 22)),
        const SizedBox(height: 20),
        EqualHeightGrid(
          columns: columns,
          spacing: 18,
          runSpacing: 18,
          children: [
            for (var i = 0; i < services.length; i++)
              Reveal(
                delay: Duration(milliseconds: 70 * (i % columns)),
                child: _ServiceCard(services[i]),
              ),
          ],
        ),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard(this.service);

  final ServiceData service;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(service.icon),
          const SizedBox(height: 16),
          Text(service.title, style: AppText.h3(size: 17.5)),
          const SizedBox(height: 8),
          Text(service.description, style: AppText.body(size: 14.5)),
        ],
      ),
    );
  }
}
