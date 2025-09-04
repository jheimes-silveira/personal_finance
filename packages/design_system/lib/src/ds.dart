import 'package:flutter/material.dart';
import '../design_system.dart';

class Ds extends InheritedWidget {
  final DsTheme theme;
  final DsSpace space;

  const Ds({
    super.key,
    required this.theme,
    required super.child,
    this.space = const DsSpace(
      none: AppDimensions.none,
      xs: AppDimensions.xs,
      sm: AppDimensions.sm,
      md: AppDimensions.md,
      lg: AppDimensions.lg,
      xl: AppDimensions.xl,
      xxl: AppDimensions.xxl,
      xxxl: AppDimensions.xxxl,
    ),
  });

  static Ds of(BuildContext context) {
    final Ds? result = context.dependOnInheritedWidgetOfExactType<Ds>();
    assert(result != null, 'No Ds found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(Ds oldWidget) {
    return theme != oldWidget.theme ||
        space != oldWidget.space;
  }
}

extension DsExtension on BuildContext {
  Ds get ds => Ds.of(this);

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
}
