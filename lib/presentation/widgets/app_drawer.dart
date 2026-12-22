import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:nimbus/presentation/pages/home/sections/nav_section/site_nav_bar.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/utils/functions.dart';
import 'package:nimbus/values/values.dart';

/// Slide-in menu for phones and tablets.
class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.links,
    required this.activeIndex,
    required this.onLinkTap,
    required this.onLogoTap,
    required this.onHireMe,
  });

  final List<NavLink> links;
  final int activeIndex;
  final ValueChanged<int> onLinkTap;
  final VoidCallback onLogoTap;
  final VoidCallback onHireMe;

  @override
  Widget build(BuildContext context) {
    void closeThen(VoidCallback action) {
      Navigator.of(context).pop();
      action();
    }

    return Drawer(
      width: math.min(340, context.screenWidth * 0.86),
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 16, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: BrandLogo(onTap: () => closeThen(onLogoTap)),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close menu',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: AppColors.ink),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  children: [
                    for (var i = 0; i < links.length; i++)
                      _DrawerLink(
                        label: links[i].label,
                        active: i == activeIndex,
                        onTap: () => closeThen(() => onLinkTap(i)),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppButton(
                      label: 'Hire Me',
                      expand: true,
                      onPressed: () => closeThen(onHireMe),
                    ),
                    const SizedBox(height: 10),
                    AppButton(
                      label: 'Download CV',
                      icon: Icons.download_rounded,
                      kind: ButtonKind.secondary,
                      expand: true,
                      onPressed: () =>
                          openUrlLink(StringConst.DOWNLOAD_CV_URL),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (final social in Data.socialLinks) ...[
                          IconCircleButton(
                            icon: social.icon,
                            tooltip: social.label,
                            onPressed: () => openUrlLink(social.url),
                          ),
                          if (social != Data.socialLinks.last)
                            const SizedBox(width: 10),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerLink extends StatelessWidget {
  const _DrawerLink({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, right: 6),
      child: Material(
        color: active ? AppColors.brandSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: AppText.label(
                      size: 16.5,
                      color: active ? AppColors.brand : AppColors.ink,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: active ? AppColors.brand : AppColors.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
