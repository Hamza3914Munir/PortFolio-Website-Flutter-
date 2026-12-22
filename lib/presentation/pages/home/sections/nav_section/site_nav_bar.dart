import 'package:flutter/material.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/utils/functions.dart';
import 'package:nimbus/values/values.dart';

/// A section the navigation can jump to.
class NavLink {
  NavLink(this.label) : key = GlobalKey();

  final String label;
  final GlobalKey key;
}

/// "HM" mark with the name; tapping it scrolls to the top.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, required this.onTap, this.showRole = true});

  final VoidCallback onTap;
  final bool showRole;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${StringConst.FULL_NAME}, back to top',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.brandBright, AppColors.brandDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  StringConst.NAME_ABBREV,
                  style: AppText.label(color: Colors.white, size: 15)
                      .copyWith(fontWeight: FontWeight.w800, letterSpacing: 0.5),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringConst.FULL_NAME,
                    style: AppText.label(size: 16.5)
                        .copyWith(fontWeight: FontWeight.w800),
                  ),
                  if (showRole)
                    Text(
                      StringConst.POSITION,
                      style: AppText.small(size: 12.5, weight: FontWeight.w400),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SiteNavBar extends StatelessWidget {
  const SiteNavBar({
    super.key,
    required this.links,
    required this.activeIndex,
    required this.elevated,
    required this.onLinkTap,
    required this.onLogoTap,
    required this.onMenuTap,
    required this.onHireMe,
  });

  final List<NavLink> links;
  final int activeIndex;
  final bool elevated;
  final ValueChanged<int> onLinkTap;
  final VoidCallback onLogoTap;
  final VoidCallback onMenuTap;
  final VoidCallback onHireMe;

  @override
  Widget build(BuildContext context) {
    final width = context.screenWidth;
    final showLinks = width >= 1120;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: kNavHeight,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: elevated ? AppColors.border : Colors.transparent,
          ),
        ),
        boxShadow: elevated
            ? const [
                BoxShadow(
                  color: Color(0x0F0B1B33),
                  blurRadius: 20,
                  offset: Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: ContentWidth(
        child: Row(
          children: [
            BrandLogo(onTap: onLogoTap, showRole: width >= 380),
            const Spacer(),
            if (showLinks) ...[
              for (var i = 0; i < links.length; i++)
                _NavLinkButton(
                  label: links[i].label,
                  active: i == activeIndex,
                  onTap: () => onLinkTap(i),
                ),
              const SizedBox(width: 18),
              AppButton(
                label: 'Download CV',
                icon: Icons.download_rounded,
                kind: ButtonKind.secondary,
                compact: true,
                onPressed: () => openUrlLink(StringConst.DOWNLOAD_CV_URL),
              ),
              const SizedBox(width: 10),
              AppButton(label: 'Hire Me', compact: true, onPressed: onHireMe),
            ] else ...[
              if (width >= 480) ...[
                AppButton(label: 'Hire Me', compact: true, onPressed: onHireMe),
                const SizedBox(width: 6),
              ],
              IconButton(
                tooltip: 'Menu',
                onPressed: onMenuTap,
                icon: const Icon(
                  Icons.menu_rounded,
                  size: 28,
                  color: AppColors.ink,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavLinkButton extends StatefulWidget {
  const _NavLinkButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavLinkButton> createState() => _NavLinkButtonState();
}

class _NavLinkButtonState extends State<_NavLinkButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.active || _hover;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: widget.onTap,
        onHover: (value) => setState(() => _hover = value),
        borderRadius: BorderRadius.circular(8),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(13, 10, 13, 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: AppText.label(
                  size: 14.5,
                  color: highlighted ? AppColors.brand : AppColors.ink,
                ),
              ),
              const SizedBox(height: 5),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: widget.active ? 18 : 0,
                height: 3,
                decoration: BoxDecoration(
                  color: AppColors.brand,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
