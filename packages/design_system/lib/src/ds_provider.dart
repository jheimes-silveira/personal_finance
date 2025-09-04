import 'package:design_system/src/ds.dart';
import 'package:flutter/material.dart';

import 'ds_theme.dart';

typedef DsThemeBuilder =
    Widget Function(ThemeMode themeMode, ThemeData light, ThemeData dark);

class DsProvider extends StatelessWidget {
  final DsTheme theme;
  final DsTheme? darkTheme;
  final ThemeMode? themeMode;
  final DsThemeBuilder builder;

  const DsProvider({
    super.key,
    required this.theme,
    this.darkTheme,
    this.themeMode,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return Ds(
      theme: theme,
      child: builder(
        themeMode ?? ThemeMode.system,
        theme.data,
        darkTheme?.data ?? theme.data,
      ),
    );
  }
}
