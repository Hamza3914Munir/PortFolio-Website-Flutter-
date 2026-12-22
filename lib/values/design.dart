part of 'values.dart';

/// Typography for the redesigned site. One family (Plus Jakarta Sans) in four
/// weights keeps the font download small.
class AppText {
  static TextStyle _font({
    double size = 16,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.ink,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Loads the four weights before the first frame, so text never flashes
  /// in a fallback font. Gives up after a few seconds on slow networks.
  static Future<void> preload() async {
    try {
      await GoogleFonts.pendingFonts([
        GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w400),
        GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
        GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700),
        GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800),
      ]).timeout(const Duration(seconds: 5));
    } catch (_) {
      // The fonts still swap in once they finish loading.
    }
  }

  static TextStyle display(bool mobile) => _font(
        size: mobile ? 38 : 58,
        weight: FontWeight.w800,
        height: 1.08,
        letterSpacing: mobile ? -1.0 : -1.8,
      );

  static TextStyle h2(bool mobile) => _font(
        size: mobile ? 30 : 42,
        weight: FontWeight.w800,
        height: 1.15,
        letterSpacing: mobile ? -0.6 : -1.1,
      );

  static TextStyle h3({double size = 19, Color color = AppColors.ink}) => _font(
        size: size,
        weight: FontWeight.w700,
        color: color,
        height: 1.3,
        letterSpacing: -0.2,
      );

  static TextStyle lead(bool mobile) => _font(
        size: mobile ? 19 : 23,
        weight: FontWeight.w600,
        height: 1.4,
        letterSpacing: -0.3,
      );

  static TextStyle bodyLg({Color color = AppColors.body}) =>
      _font(size: 17, color: color, height: 1.7);

  static TextStyle body({Color color = AppColors.body, double size = 15.5}) =>
      _font(size: size, color: color, height: 1.65);

  static TextStyle small({
    Color color = AppColors.muted,
    FontWeight weight = FontWeight.w600,
    double size = 13.5,
  }) =>
      _font(size: size, color: color, weight: weight, height: 1.4);

  static TextStyle label({Color color = AppColors.ink, double size = 15}) =>
      _font(size: size, weight: FontWeight.w600, color: color, height: 1.3);

  static TextStyle button({Color color = Colors.white, bool compact = false}) =>
      _font(
        size: compact ? 14.5 : 15.5,
        weight: FontWeight.w700,
        color: color,
        height: 1.2,
      );

  static TextStyle chip({Color color = AppColors.brandDark}) => _font(
        size: 13,
        weight: FontWeight.w600,
        color: color,
        height: 1.2,
      );

  static TextStyle eyebrow({Color color = AppColors.brand}) => _font(
        size: 12.5,
        weight: FontWeight.w700,
        color: color,
        letterSpacing: 1.8,
      );

  static TextStyle stat(bool mobile) => _font(
        size: mobile ? 30 : 40,
        weight: FontWeight.w800,
        height: 1.1,
        letterSpacing: -1.0,
      ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}

class AppShadow {
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0A0B1B33),
      blurRadius: 18,
      offset: Offset(0, 6),
    ),
  ];

  static const List<BoxShadow> cardHover = [
    BoxShadow(
      color: Color(0x1A0B1B33),
      blurRadius: 36,
      offset: Offset(0, 18),
    ),
  ];

  static const List<BoxShadow> float = [
    BoxShadow(
      color: Color(0x240B1B33),
      blurRadius: 30,
      offset: Offset(0, 14),
    ),
  ];
}
