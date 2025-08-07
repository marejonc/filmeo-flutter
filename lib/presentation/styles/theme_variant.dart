import 'package:filmeo/presentation/styles/app_colors.dart';
import 'package:filmeo/presentation/styles/app_typography.dart';
import 'package:filmeo/presentation/styles/theme.dart';

extension AppThemeVariants on AppTheme {
  /// Dark theme colors based on the design tokens
  static AppTheme dark() => AppTheme(
    // Dark theme colors
    background: AppColors.darkBackground,
    secondaryBackground: AppColors.darkSecondaryBackground,
    divider: AppColors.darkDivider,
    secondaryElements: AppColors.darkSecondaryElements,
    typo: AppColors.darkTypo,
    tag: AppColors.darkTag,
    buttonInactive: AppColors.darkButtonInactive,
    buttonText: AppColors.darkButtonText,
    inactiveLink: AppColors.darkInactiveLink,
    ratingsBackground: AppColors.darkRatingsBackground,
    activeLink: AppColors.darkActiveLink,

    // Universal colors
    primaryColor: AppColors.primaryColor,
    error: AppColors.error,
    white: AppColors.white,
    black100: AppColors.black100,
    black30: AppColors.black30,
    tertiary: AppColors.tertiary,
    movieActorOverlay: AppColors.movieActorOverlay,
    backgroundBlur: AppColors.backgroundBlur,

    // Typography
    h1: AppTypography.h1.copyWith(color: AppColors.darkTypo),
    h2: AppTypography.h2.copyWith(color: AppColors.darkTypo),
    h3: AppTypography.h3.copyWith(color: AppColors.darkTypo),
    h4: AppTypography.h4.copyWith(color: AppColors.darkTypo),
    h6: AppTypography.h6.copyWith(color: AppColors.darkTypo),
    b1: AppTypography.b1.copyWith(color: AppColors.darkTypo),
    b2: AppTypography.b2.copyWith(color: AppColors.darkTypo),
    b3: AppTypography.b3.copyWith(color: AppColors.darkTypo),
    b4: AppTypography.b4.copyWith(color: AppColors.darkTypo),
    b5: AppTypography.b5.copyWith(color: AppColors.darkTypo),
    b6: AppTypography.b6.copyWith(color: AppColors.darkTypo),
    b7: AppTypography.b7.copyWith(color: AppColors.darkTypo),
    b8: AppTypography.b8.copyWith(color: AppColors.darkTypo),
    info: AppTypography.info.copyWith(color: AppColors.darkTypo),
    info2: AppTypography.info2.copyWith(color: AppColors.darkTypo),
    infoRoundedDiagram: AppTypography.infoRoundedDiagram.copyWith(color: AppColors.darkTypo),
    smallInfo: AppTypography.smallInfo.copyWith(color: AppColors.darkTypo),
    smallInfo2: AppTypography.smallInfo2.copyWith(color: AppColors.darkTypo),
  );

  /// Light theme colors based on the design tokens
  static AppTheme light() => AppTheme(
    // Light theme colors
    background: AppColors.lightBackground,
    secondaryBackground: AppColors.lightSecondaryBackground,
    divider: AppColors.lightDivider,
    secondaryElements: AppColors.lightSecondaryElements,
    typo: AppColors.lightTypo,
    tag: AppColors.lightTag,
    buttonInactive: AppColors.lightButtonInactive,
    buttonText: AppColors.lightButtonText,
    inactiveLink: AppColors.lightInactiveLink,
    ratingsBackground: AppColors.lightRatingsBackground,
    activeLink: AppColors.lightActiveLink,

    // Universal colors
    primaryColor: AppColors.primaryColor,
    error: AppColors.error,
    white: AppColors.white,
    black100: AppColors.black100,
    black30: AppColors.black30,
    tertiary: AppColors.tertiary,
    movieActorOverlay: AppColors.movieActorOverlay,
    backgroundBlur: AppColors.backgroundBlur,

    // Typography
    h1: AppTypography.h1.copyWith(color: AppColors.lightTypo),
    h2: AppTypography.h2.copyWith(color: AppColors.lightTypo),
    h3: AppTypography.h3.copyWith(color: AppColors.lightTypo),
    h4: AppTypography.h4.copyWith(color: AppColors.lightTypo),
    h6: AppTypography.h6.copyWith(color: AppColors.lightTypo),
    b1: AppTypography.b1.copyWith(color: AppColors.lightTypo),
    b2: AppTypography.b2.copyWith(color: AppColors.lightTypo),
    b3: AppTypography.b3.copyWith(color: AppColors.lightTypo),
    b4: AppTypography.b4.copyWith(color: AppColors.lightTypo),
    b5: AppTypography.b5.copyWith(color: AppColors.lightTypo),
    b6: AppTypography.b6.copyWith(color: AppColors.lightTypo),
    b7: AppTypography.b7.copyWith(color: AppColors.lightTypo),
    b8: AppTypography.b8.copyWith(color: AppColors.lightTypo),
    info: AppTypography.info.copyWith(color: AppColors.lightTypo),
    info2: AppTypography.info2.copyWith(color: AppColors.lightTypo),
    infoRoundedDiagram: AppTypography.infoRoundedDiagram.copyWith(color: AppColors.lightTypo),
    smallInfo: AppTypography.smallInfo.copyWith(color: AppColors.lightTypo),
    smallInfo2: AppTypography.smallInfo2.copyWith(color: AppColors.lightTypo),
  );
}
