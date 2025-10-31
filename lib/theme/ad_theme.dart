import 'package:flutter/material.dart';
import 'ad_colors.dart';

class AdThemeData {
  const AdThemeData({
    required this.colors,
    this.radiusSm = 6,
    this.radiusMd = 8,
    this.radiusLg = 12,
  });

  final AdColors colors;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;

  static AdThemeData defaultTheme() {
    return AdThemeData(
      colors: AdColors(
        primary: AdPalette.blue[6]!,
        onPrimary: Colors.white,
        link: AdPalette.blue[6]!,
        surface: AdPalette.gray[1]!,
        text: AdPalette.gray[11]!,
        mutedText: AdPalette.gray[7]!,
        border: AdPalette.gray[5]!,
        success: AdPalette.green[6]!,
        warning: AdPalette.gold[6]!,
        error: AdPalette.red[6]!,
        primaryPalette: AdPalette.blue,
        successPalette: AdPalette.green,
        warningPalette: AdPalette.gold,
        errorPalette: AdPalette.red,
        grayPalette: AdPalette.gray,
      ),
    );
  }
}

class AdColors {
  const AdColors({
    required this.primary,
    required this.onPrimary,
    required this.link,
    required this.surface,
    required this.text,
    required this.mutedText,
    required this.border,
    required this.success,
    required this.warning,
    required this.error,
    required this.primaryPalette,
    required this.successPalette,
    required this.warningPalette,
    required this.errorPalette,
    required this.grayPalette,
  });

  final Color primary;
  final Color onPrimary;
  final Color link;
  final Color surface;
  final Color text;
  final Color mutedText;
  final Color border;
  final Color success;
  final Color warning;
  final Color error;

  final Map<int, Color> primaryPalette;
  final Map<int, Color> successPalette;
  final Map<int, Color> warningPalette;
  final Map<int, Color> errorPalette;
  final Map<int, Color> grayPalette;
}

class AdTheme extends InheritedWidget {
  const AdTheme({super.key, required this.data, required super.child});

  final AdThemeData data;

  static AdThemeData of(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<AdTheme>();
    return inherited?.data ?? _default();
  }

  static AdThemeData _default() {
    return AdThemeData(
      colors: AdColors(
        primary: AdPalette.blue[6]!,
        onPrimary: Colors.white,
        link: AdPalette.blue[6]!,
        surface: AdPalette.gray[1]!,
        text: AdPalette.gray[11]!,
        mutedText: AdPalette.gray[7]!,
        border: AdPalette.gray[5]!,
        success: AdPalette.green[6]!,
        warning: AdPalette.gold[6]!,
        error: AdPalette.red[6]!,
        primaryPalette: AdPalette.blue,
        successPalette: AdPalette.green,
        warningPalette: AdPalette.gold,
        errorPalette: AdPalette.red,
        grayPalette: AdPalette.gray,
      ),
    );
  }

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) => false;
}
