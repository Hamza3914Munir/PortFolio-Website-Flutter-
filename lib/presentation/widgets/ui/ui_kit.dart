import 'dart:async';

import 'package:flutter/material.dart';
import 'package:nimbus/values/values.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Screen-width breakpoints used across the site.
class Breakpoints {
  static const double mobile = 640;
  static const double tablet = 1024;
}

const double kMaxContentWidth = 1180;
const double kNavHeight = 72;

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  bool get isMobile => screenWidth < Breakpoints.mobile;
  bool get isDesktop => screenWidth >= Breakpoints.tablet;
}

double sidePadding(BuildContext context) {
  final width = context.screenWidth;
  if (width < Breakpoints.mobile) return 20;
  if (width < Breakpoints.tablet) return 32;
  return 40;
}

/// Centres [child] with a maximum width and responsive side padding.
class ContentWidth extends StatelessWidget {
  const ContentWidth({
    super.key,
    required this.child,
    this.maxWidth = kMaxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final side = sidePadding(context);
    return Center(
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(maxWidth: maxWidth + side * 2),
        padding: EdgeInsets.symmetric(horizontal: side),
        child: child,
      ),
    );
  }
}

/// A full-width page section with vertical spacing and an optional
/// background colour.
class PageSection extends StatelessWidget {
  const PageSection({
    super.key,
    required this.child,
    this.color,
    this.paddingTop,
    this.paddingBottom,
  });

  final Widget child;
  final Color? color;
  final double? paddingTop;
  final double? paddingBottom;

  @override
  Widget build(BuildContext context) {
    final vertical = context.isMobile ? 72.0 : 104.0;
    return Container(
      width: double.infinity,
      color: color,
      padding: EdgeInsets.only(
        top: paddingTop ?? vertical,
        bottom: paddingBottom ?? vertical,
      ),
      child: ContentWidth(child: child),
    );
  }
}

/// Small uppercase label above a section title.
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.light = false});

  final String text;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : AppColors.brand;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 2,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(text.toUpperCase(), style: AppText.eyebrow(color: color)),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.centered = false,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final textAlign = centered ? TextAlign.center : TextAlign.start;
    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Eyebrow(eyebrow),
        const SizedBox(height: 14),
        Text(title, style: AppText.h2(mobile), textAlign: textAlign),
        if (subtitle != null) ...[
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              subtitle!,
              style: AppText.bodyLg(),
              textAlign: textAlign,
            ),
          ),
        ],
      ],
    );
  }
}

enum ButtonKind { primary, secondary, light, ghostLight }

/// Main call-to-action button. Keyboard focusable, with hover and focus
/// states.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.kind = ButtonKind.primary,
    this.compact = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final ButtonKind kind;
  final bool compact;
  final bool expand;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _hover = false;
  bool _focus = false;

  @override
  Widget build(BuildContext context) {
    final Color background;
    final Color hoverBackground;
    final Color foreground;
    final Color borderColor;
    switch (widget.kind) {
      case ButtonKind.primary:
        background = AppColors.brand;
        hoverBackground = AppColors.brandDark;
        foreground = Colors.white;
        borderColor = Colors.transparent;
      case ButtonKind.secondary:
        background = Colors.white;
        hoverBackground = AppColors.brandSoft;
        foreground = AppColors.ink;
        borderColor = AppColors.border;
      case ButtonKind.light:
        background = Colors.white;
        hoverBackground = const Color(0xFFEFF5FF);
        foreground = AppColors.brandDark;
        borderColor = Colors.transparent;
      case ButtonKind.ghostLight:
        background = Colors.white.withValues(alpha: 0.08);
        hoverBackground = Colors.white.withValues(alpha: 0.18);
        foreground = Colors.white;
        borderColor = Colors.white.withValues(alpha: 0.45);
    }
    final iconSize = widget.compact ? 16.0 : 18.0;
    final radius = BorderRadius.circular(12);

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: widget.onPressed,
        onHover: (value) => setState(() => _hover = value),
        onFocusChange: (value) => setState(() => _focus = value),
        borderRadius: radius,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: widget.compact
              ? const EdgeInsets.symmetric(horizontal: 16, vertical: 11)
              : const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          decoration: BoxDecoration(
            color: _hover ? hoverBackground : background,
            borderRadius: radius,
            border: Border.all(
              color: _focus ? AppColors.brandBright : borderColor,
              width: _focus ? 2 : 1.2,
            ),
            boxShadow: widget.kind == ButtonKind.primary
                ? [
                    BoxShadow(
                      color: AppColors.brand
                          .withValues(alpha: _hover ? 0.32 : 0.2),
                      blurRadius: _hover ? 24 : 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: iconSize, color: foreground),
                const SizedBox(width: 10),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.button(
                    color: foreground,
                    compact: widget.compact,
                  ),
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: 10),
                AnimatedSlide(
                  offset: Offset(_hover ? 0.2 : 0, 0),
                  duration: const Duration(milliseconds: 180),
                  child: Icon(
                    widget.trailingIcon,
                    size: iconSize,
                    color: foreground,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Round icon button (social links, close buttons).
class IconCircleButton extends StatefulWidget {
  const IconCircleButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 44,
    this.onDark = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final double size;
  final bool onDark;

  @override
  State<IconCircleButton> createState() => _IconCircleButtonState();
}

class _IconCircleButtonState extends State<IconCircleButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final Color background;
    final Color iconColor;
    final Color borderColor;
    if (widget.onDark) {
      background = _hover ? Colors.white : Colors.white.withValues(alpha: 0.1);
      iconColor = _hover ? AppColors.brandDark : Colors.white;
      borderColor = Colors.white.withValues(alpha: 0.25);
    } else {
      background = _hover ? AppColors.brand : Colors.white;
      iconColor = _hover ? Colors.white : AppColors.ink;
      borderColor = _hover ? AppColors.brand : AppColors.border;
    }
    return Tooltip(
      message: widget.tooltip,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: widget.onPressed,
          onHover: (value) => setState(() => _hover = value),
          customBorder: const CircleBorder(),
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: widget.size,
            height: widget.size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
              border: Border.all(color: borderColor),
            ),
            child: Icon(
              widget.icon,
              size: widget.size * 0.4,
              color: iconColor,
            ),
          ),
        ),
      ),
    );
  }
}

/// Rounded pill label.
class TagChip extends StatelessWidget {
  const TagChip(
    this.label, {
    super.key,
    this.icon,
    this.foreground = AppColors.brandDark,
    this.background = AppColors.brandSoft,
    this.borderColor,
  });

  final String label;
  final IconData? icon;
  final Color foreground;
  final Color background;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: borderColor == null ? null : Border.all(color: borderColor!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(label, style: AppText.chip(color: foreground)),
          ),
        ],
      ),
    );
  }
}

/// Square icon tile with a soft brand background.
class IconTile extends StatelessWidget {
  const IconTile(this.icon, {super.key, this.size = 46});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.brandSoft,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, size: size * 0.48, color: AppColors.brand),
    );
  }
}

/// White card that lifts slightly on hover.
class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.onTap,
    this.radius = 20,
    this.clip = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double radius;
  final bool clip;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
      padding: widget.padding,
      clipBehavior: widget.clip ? Clip.antiAlias : Clip.none,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(widget.radius),
        border: Border.all(
          color: _hover
              ? AppColors.brand.withValues(alpha: 0.3)
              : AppColors.border,
        ),
        boxShadow: _hover ? AppShadow.cardHover : AppShadow.card,
      ),
      child: widget.child,
    );
    // The hover area stays put while the card moves, so the pointer never
    // flickers in and out at the bottom edge.
    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: widget.onTap == null
          ? card
          : GestureDetector(onTap: widget.onTap, child: card),
    );
  }
}

/// Fades and slides [child] in the first time it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offset = 28,
  });

  final Widget child;
  final Duration delay;
  final double offset;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  );
  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  final Key _detectorKey = UniqueKey();
  bool _started = false;
  bool _reported = false;
  Timer? _fallback;

  @override
  void initState() {
    super.initState();
    // Safety net: if visibility reports never arrive, show the content
    // anyway so nothing can stay hidden.
    _fallback = Timer(const Duration(seconds: 3), () {
      if (!_reported) _start(Duration.zero);
    });
  }

  void _start(Duration delay) {
    if (_started) return;
    _started = true;
    Future.delayed(delay, () {
      if (mounted) _controller.forward();
    });
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    _reported = true;
    if (_started) return;
    final seenEnough =
        info.visibleFraction > 0.25 || info.visibleBounds.height > 100;
    if (seenEnough) _start(widget.delay);
  }

  @override
  void dispose() {
    _fallback?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Visitors who turned on "reduce motion" get the content without
    // animation.
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      return widget.child;
    }
    // The detector sits outside the fading child: a fully transparent child
    // is not painted, and the detector must still be painted to report.
    return VisibilityDetector(
      key: _detectorKey,
      onVisibilityChanged: _onVisibilityChanged,
      child: AnimatedBuilder(
        animation: _animation,
        child: widget.child,
        builder: (context, child) {
          final value = _animation.value;
          return Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, widget.offset * (1 - value)),
              child: child,
            ),
          );
        },
      ),
    );
  }
}

/// Counts up to [value] the first time it becomes visible.
class CountUp extends StatefulWidget {
  const CountUp({
    super.key,
    required this.value,
    required this.style,
    this.decimals = 0,
    this.suffix = '',
  });

  final double value;
  final int decimals;
  final String suffix;
  final TextStyle style;

  @override
  State<CountUp> createState() => _CountUpState();
}

class _CountUpState extends State<CountUp> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  final Key _detectorKey = UniqueKey();
  bool _reported = false;
  Timer? _fallback;

  @override
  void initState() {
    super.initState();
    // Same safety net as [Reveal]: never leave the number at zero.
    _fallback = Timer(const Duration(seconds: 3), () {
      if (!_reported && mounted && _controller.isDismissed) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _fallback?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      return Text(
        '${widget.value.toStringAsFixed(widget.decimals)}${widget.suffix}',
        style: widget.style,
      );
    }
    return VisibilityDetector(
      key: _detectorKey,
      onVisibilityChanged: (info) {
        _reported = true;
        if (info.visibleFraction > 0.5 && _controller.isDismissed) {
          _controller.forward();
        }
      },
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, _) {
          final current = widget.value * _animation.value;
          return Text(
            '${current.toStringAsFixed(widget.decimals)}${widget.suffix}',
            style: widget.style,
          );
        },
      ),
    );
  }
}

/// Lays [children] out in rows of [columns]; cards in a row share the
/// tallest card's height.
class EqualHeightGrid extends StatelessWidget {
  const EqualHeightGrid({
    super.key,
    required this.columns,
    required this.children,
    this.spacing = 20,
    this.runSpacing = 20,
  });

  final int columns;
  final List<Widget> children;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var start = 0; start < children.length; start += columns) {
      final cells = <Widget>[];
      for (var column = 0; column < columns; column++) {
        if (column > 0) cells.add(SizedBox(width: spacing));
        final index = start + column;
        cells.add(
          Expanded(
            child: index < children.length
                ? children[index]
                : const SizedBox.shrink(),
          ),
        );
      }
      if (rows.isNotEmpty) rows.add(SizedBox(height: runSpacing));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: cells,
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }
}

/// Small bordered link button used on project cards (Google Play, App
/// Store, GitHub, website).
class LinkPill extends StatefulWidget {
  const LinkPill({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  State<LinkPill> createState() => _LinkPillState();
}

class _LinkPillState extends State<LinkPill> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final foreground = _hover ? Colors.white : AppColors.ink;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: widget.onPressed,
        onHover: (value) => setState(() => _hover = value),
        borderRadius: BorderRadius.circular(10),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: _hover ? AppColors.ink : AppColors.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hover ? AppColors.ink : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 14, color: foreground),
              const SizedBox(width: 8),
              Text(widget.label, style: AppText.chip(color: foreground)),
            ],
          ),
        ),
      ),
    );
  }
}
