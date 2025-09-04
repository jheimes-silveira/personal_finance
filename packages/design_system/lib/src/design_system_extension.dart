import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_icons.dart';
import '../theme/app_animations.dart';
import '../theme/app_theme.dart';

extension DesignSystemExtension on BuildContext {
  // Theme
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  IconThemeData get iconTheme => theme.iconTheme;
  AppBarTheme get appBarTheme => theme.appBarTheme;
  InputDecorationTheme get inputDecorationTheme => theme.inputDecorationTheme;
  ElevatedButtonThemeData get elevatedButtonTheme => theme.elevatedButtonTheme;
  TextButtonThemeData get textButtonTheme => theme.textButtonTheme;
  OutlinedButtonThemeData get outlinedButtonTheme => theme.outlinedButtonTheme;
  BottomSheetThemeData get bottomSheetTheme => theme.bottomSheetTheme;
  BottomNavigationBarThemeData get bottomNavigationBarTheme =>
      theme.bottomNavigationBarTheme;
  FloatingActionButtonThemeData get floatingActionButtonTheme =>
      theme.floatingActionButtonTheme;
  SnackBarThemeData get snackBarTheme => theme.snackBarTheme;
  ChipThemeData get chipTheme => theme.chipTheme;
  DividerThemeData get dividerTheme => theme.dividerTheme;
  TooltipThemeData get tooltipTheme => theme.tooltipTheme;
  PopupMenuThemeData get popupMenuTheme => theme.popupMenuTheme;
  NavigationRailThemeData get navigationRailTheme => theme.navigationRailTheme;
  NavigationDrawerThemeData get navigationDrawerTheme =>
      theme.navigationDrawerTheme;
  MaterialTapTargetSize get materialTapTargetSize =>
      theme.materialTapTargetSize;
  PageTransitionsTheme get pageTransitionsTheme => theme.pageTransitionsTheme;
  TargetPlatform get platform => theme.platform;
  VisualDensity get visualDensity => theme.visualDensity;
  bool get useMaterial3 => theme.useMaterial3;

  // Media Query
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => mediaQuery.size;
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;
  double get statusBarHeight => mediaQuery.padding.top;
  double get bottomBarHeight => mediaQuery.padding.bottom;
  bool get isLandscape => mediaQuery.orientation == Orientation.landscape;
  bool get isPortrait => mediaQuery.orientation == Orientation.portrait;
  double get devicePixelRatio => mediaQuery.devicePixelRatio;
  bool get isDarkMode => mediaQuery.platformBrightness == Brightness.dark;
  bool get isLightMode => mediaQuery.platformBrightness == Brightness.light;

  // Design System
  AppColors get colors => AppColors();
  AppDimensions get dimensions => AppDimensions();
  AppTextStyles get textStyles => AppTextStyles();
  AppIcons get icons => AppIcons();
  AppAnimations get animations => AppAnimations();
  AppTheme get appTheme => AppTheme();
}
