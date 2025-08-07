import 'package:flutter/material.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'theme.tailor.dart';

@TailorMixin()
class AppTheme extends ThemeExtension<AppTheme> with _$AppThemeTailorMixin {
  const AppTheme({
    required this.background,
    required this.secondaryBackground,
    required this.divider,
    required this.secondaryElements,
    required this.typo,
    required this.tag,
    required this.buttonInactive,
    required this.buttonText,
    required this.inactiveLink,
    required this.ratingsBackground,
    required this.activeLink,
    required this.primaryColor,
    required this.error,
    required this.white,
    required this.black100,
    required this.black30,
    required this.tertiary,
    required this.movieActorOverlay,
    required this.backgroundBlur,
    // Typography
    required this.h1,
    required this.h2,
    required this.h3,
    required this.h4,
    required this.h6,
    required this.b1,
    required this.b2,
    required this.b3,
    required this.b4,
    required this.b5,
    required this.b6,
    required this.b7,
    required this.b8,
    required this.info,
    required this.info2,
    required this.infoRoundedDiagram,
    required this.smallInfo,
    required this.smallInfo2,
  });

  @override
  final Color background;
  @override
  final Color secondaryBackground;
  @override
  final Color divider;
  @override
  final Color secondaryElements;
  @override
  final Color typo;
  @override
  final Color tag;
  @override
  final Color buttonInactive;
  @override
  final Color buttonText;
  @override
  final Color inactiveLink;
  @override
  final Color ratingsBackground;
  @override
  final Color activeLink;
  @override
  final Color primaryColor;
  @override
  final Color error;
  @override
  final Color white;
  @override
  final Color black100;
  @override
  final Color black30;
  @override
  final Color tertiary;
  @override
  final Color movieActorOverlay;
  @override
  final Color backgroundBlur;

  // Typography
  @override
  final TextStyle h1;
  @override
  final TextStyle h2;
  @override
  final TextStyle h3;
  @override
  final TextStyle h4;
  @override
  final TextStyle h6;
  @override
  final TextStyle b1;
  @override
  final TextStyle b2;
  @override
  final TextStyle b3;
  @override
  final TextStyle b4;
  @override
  final TextStyle b5;
  @override
  final TextStyle b6;
  @override
  final TextStyle b7;
  @override
  final TextStyle b8;
  @override
  final TextStyle info;
  @override
  final TextStyle info2;
  @override
  final TextStyle infoRoundedDiagram;
  @override
  final TextStyle smallInfo;
  @override
  final TextStyle smallInfo2;
}
