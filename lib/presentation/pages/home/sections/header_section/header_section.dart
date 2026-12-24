import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:nimbus/presentation/pages/home/sections/statistics_section.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/utils/functions.dart';
import 'package:nimbus/values/values.dart';

/// Top of the page: name, role, summary, calls to action, photo and the
/// key numbers.
class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key, required this.onHireMe});

  final VoidCallback onHireMe;

  @override
  Widget build(BuildContext context) {
    final width = context.screenWidth;
    final wide = width >= 980;
    final mobile = context.isMobile;
    final photoSize = wide ? 500.0 : math.min(mobile ? 300.0 : 400.0, width - 60);

    final text = _HeroText(centered: !wide, onHireMe: onHireMe);
    final visual = _HeroVisual(size: photoSize);

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF1F6FF), Colors.white],
        ),
      ),
      padding: EdgeInsets.only(top: wide ? 56 : 32, bottom: wide ? 72 : 56),
      child: ContentWidth(
        child: Column(
          children: [
            if (wide)
              Row(
                children: [
                  Expanded(flex: 11, child: Reveal(child: text)),
                  const SizedBox(width: 40),
                  Expanded(
                    flex: 9,
                    child: Center(
                      child: Reveal(
                        delay: const Duration(milliseconds: 150),
                        child: visual,
                      ),
                    ),
                  ),
                ],
              )
            else ...[
              Reveal(child: visual),
              const SizedBox(height: 36),
              Reveal(
                delay: const Duration(milliseconds: 120),
                child: text,
              ),
            ],
            SizedBox(height: wide ? 64 : 48),
            const Reveal(
              delay: Duration(milliseconds: 250),
              child: StatisticsSection(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText({required this.centered, required this.onHireMe});

  final bool centered;
  final VoidCallback onHireMe;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final textAlign = centered ? TextAlign.center : TextAlign.start;
    final wrapAlignment = centered ? WrapAlignment.center : WrapAlignment.start;
    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        const _RolePill(),
        const SizedBox(height: 22),
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(text: "Hi, I'm "),
              TextSpan(
                text: StringConst.FULL_NAME,
                style: const TextStyle(color: AppColors.brand),
              ),
            ],
          ),
          style: AppText.display(mobile),
          textAlign: textAlign,
        ),
        const SizedBox(height: 18),
        Text(
          StringConst.HERO_LEAD,
          style: AppText.lead(mobile),
          textAlign: textAlign,
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            StringConst.HERO_SUMMARY,
            style: AppText.bodyLg(),
            textAlign: textAlign,
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          alignment: wrapAlignment,
          spacing: 14,
          runSpacing: 12,
          children: [
            AppButton(
              label: 'Hire Me',
              trailingIcon: Icons.arrow_forward_rounded,
              onPressed: onHireMe,
            ),
            AppButton(
              label: 'Download CV',
              icon: Icons.download_rounded,
              kind: ButtonKind.secondary,
              onPressed: () => openUrlLink(StringConst.DOWNLOAD_CV_URL),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Wrap(
          alignment: wrapAlignment,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 14,
          children: [
            for (final social in Data.socialLinks)
              IconCircleButton(
                icon: social.icon,
                tooltip: social.label,
                onPressed: () => openUrlLink(social.url),
              ),
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 18,
                    color: AppColors.muted,
                  ),
                  const SizedBox(width: 6),
                  Text(StringConst.LOCATION, style: AppText.small()),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RolePill extends StatelessWidget {
  const _RolePill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 7, 14, 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadow.card,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.brandSoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.phone_iphone_rounded,
              size: 14,
              color: AppColors.brand,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              StringConst.HERO_ROLE,
              style: AppText.chip(color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroVisual extends StatelessWidget {
  const _HeroVisual({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => _build(
        math.min(size, constraints.maxWidth),
      ),
    );
  }

  Widget _build(double size) {
    final height = size * 1.1;
    final roomy = size >= 480;
    return SizedBox(
      width: size,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Soft glow behind the photo.
          Positioned(
            left: size * 0.04,
            right: size * 0.04,
            top: height * 0.1,
            bottom: 0,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFFDCE8FF), Color(0x00DCE8FF)],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Semantics(
              image: true,
              label: 'Photo of ${StringConst.FULL_NAME}',
              child: Image.asset(
                ImagePath.DEV_HEADER,
                fit: BoxFit.contain,
                alignment: Alignment.bottomCenter,
                filterQuality: FilterQuality.medium,
              ),
            ),
          ),
          // On a smaller photo the cards are wide compared to it, so they
          // move to the lower half, clear of the face.
          Positioned(
            left: 0,
            top: roomy ? height * 0.24 : null,
            bottom: roomy ? null : height * 0.26,
            child: _FloatingStat(
              icon: Icons.download_rounded,
              value: '65K+',
              label: 'VPN app downloads',
              compact: size < 360,
            ),
          ),
          Positioned(
            right: 0,
            bottom: height * (roomy ? 0.13 : 0.04),
            child: _FloatingStat(
              icon: Icons.storefront_rounded,
              value: '9 apps',
              label: 'on Google Play & App Store',
              compact: size < 360,
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingStat extends StatelessWidget {
  const _FloatingStat({
    required this.icon,
    required this.value,
    required this.label,
    required this.compact,
  });

  final IconData icon;
  final String value;
  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(10, 9, compact ? 12 : 16, 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadow.float,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconTile(icon, size: compact ? 32 : 38),
          const SizedBox(width: 10),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: AppText.h3(size: compact ? 14.5 : 16)),
              Text(
                label,
                style: AppText.small(
                  size: compact ? 11 : 12,
                  weight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
