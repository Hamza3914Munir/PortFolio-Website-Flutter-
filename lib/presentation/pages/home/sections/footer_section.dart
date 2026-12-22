import 'package:flutter/material.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/utils/functions.dart';
import 'package:nimbus/values/values.dart';

/// Contact panel and the page footer.
class FooterSection extends StatelessWidget {
  const FooterSection({
    super.key,
    required this.onHireMe,
    required this.onBackToTop,
  });

  final VoidCallback onHireMe;
  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return Column(
      children: [
        PageSection(
          paddingTop: mobile ? 24 : 40,
          paddingBottom: mobile ? 56 : 88,
          child: Reveal(child: _ContactPanel(onHireMe: onHireMe)),
        ),
        _BottomBar(onBackToTop: onBackToTop),
      ],
    );
  }
}

class _ContactPanel extends StatelessWidget {
  const _ContactPanel({required this.onHireMe});

  final VoidCallback onHireMe;

  @override
  Widget build(BuildContext context) {
    final width = context.screenWidth;
    final mobile = context.isMobile;
    final wide = width >= 980;

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Eyebrow('Contact', light: true),
        const SizedBox(height: 16),
        Text(
          StringConst.CONTACT_TITLE,
          style: AppText.h2(mobile).copyWith(color: Colors.white),
        ),
        const SizedBox(height: 14),
        Text(
          StringConst.CONTACT_DESC,
          style: AppText.bodyLg(color: Colors.white.withValues(alpha: 0.82)),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            AppButton(
              label: 'Email me',
              icon: Icons.mail_outline_rounded,
              kind: ButtonKind.light,
              onPressed: () => openUrlLink(mailtoLink()),
            ),
            AppButton(
              label: 'More ways to reach me',
              kind: ButtonKind.ghostLight,
              trailingIcon: Icons.arrow_forward_rounded,
              onPressed: onHireMe,
            ),
          ],
        ),
      ],
    );

    final tiles = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ContactTile(
          icon: Icons.mail_outline_rounded,
          label: 'Email',
          value: StringConst.DEV_EMAIL,
          onTap: () => openUrlLink(mailtoLink()),
          trailing: IconButton(
            tooltip: 'Copy email address',
            onPressed: () => copyToClipboard(
              context,
              StringConst.DEV_EMAIL,
              message: 'Email address copied',
            ),
            icon: const Icon(Icons.copy_rounded, size: 18, color: Colors.white),
          ),
        ),
        _ContactTile(
          icon: AppIcons.whatsapp,
          label: 'WhatsApp / Phone',
          value: StringConst.PHONE_NUMBER,
          onTap: () => openUrlLink(whatsAppLink()),
        ),
        _ContactTile(
          icon: AppIcons.linkedin,
          label: 'LinkedIn',
          value: 'in/hamza-munir-4912ba273',
          onTap: () => openUrlLink(StringConst.LINKED_IN_URL),
        ),
        _ContactTile(
          icon: AppIcons.github,
          label: 'GitHub',
          value: StringConst.BEHANCE_ID,
          onTap: () => openUrlLink(StringConst.GITHUB_URL),
        ),
      ],
    );

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(mobile ? 24 : 32),
        gradient: const LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [AppColors.brandDark, AppColors.brand, AppColors.brandBright],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.brand.withValues(alpha: 0.28),
            blurRadius: 48,
            offset: const Offset(0, 24),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative rings.
          Positioned(
            right: -120,
            top: -120,
            child: _Ring(size: 340),
          ),
          Positioned(
            left: -90,
            bottom: -140,
            child: _Ring(size: 280),
          ),
          Padding(
            padding: EdgeInsets.all(mobile ? 24 : (wide ? 56 : 40)),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 6, child: intro),
                      const SizedBox(width: 48),
                      Expanded(flex: 5, child: tiles),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [intro, const SizedBox(height: 32), tiles],
                  ),
          ),
        ],
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.09),
            width: 40,
          ),
        ),
      ),
    );
  }
}

class _ContactTile extends StatefulWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  State<_ContactTile> createState() => _ContactTileState();
}

class _ContactTileState extends State<_ContactTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (value) => setState(() => _hover = value),
          borderRadius: BorderRadius.circular(16),
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: _hover ? 0.18 : 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(widget.icon, size: 18, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        style: AppText.small(
                          size: 12.5,
                          color: Colors.white.withValues(alpha: 0.7),
                          weight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 2),
                      // Shrinks slightly on narrow phones instead of
                      // cutting the address off.
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          widget.value,
                          maxLines: 1,
                          style: AppText.label(color: Colors.white, size: 14.5),
                        ),
                      ),
                    ],
                  ),
                ),
                widget.trailing ??
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Icon(
                        Icons.arrow_outward_rounded,
                        size: 18,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.onBackToTop});

  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    // Leave room under the last line for the floating WhatsApp and
    // back-to-top buttons wherever they would cover it.
    final reserveForButtons = context.screenWidth < 1360;
    final copyright = Text(
      '© ${DateTime.now().year} ${StringConst.FULL_NAME}. Built with Flutter.',
      textAlign: mobile ? TextAlign.center : TextAlign.start,
      style: AppText.small(weight: FontWeight.w400),
    );
    final socials = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final social in Data.socialLinks) ...[
          IconCircleButton(
            icon: social.icon,
            tooltip: social.label,
            size: 38,
            onPressed: () => openUrlLink(social.url),
          ),
          const SizedBox(width: 8),
        ],
        TextButton.icon(
          onPressed: onBackToTop,
          icon: const Icon(Icons.arrow_upward_rounded, size: 16),
          label: const Text('Back to top'),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.ink,
            textStyle: AppText.label(size: 14),
          ),
        ),
      ],
    );

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: EdgeInsets.only(top: 22, bottom: reserveForButtons ? 92 : 22),
      child: ContentWidth(
        child: mobile
            ? Column(
                children: [socials, const SizedBox(height: 14), copyright],
              )
            : Row(children: [Expanded(child: copyright), socials]),
      ),
    );
  }
}
