import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

class DsTheme {
  final ThemeData _themeData;
  final DsColors _colors;

  ThemeData get data => _themeData;
  DsColors get colors => _colors;

  DsTheme({
    Color? primaryColor,
    ColorScheme? colorScheme,
    required DsColors colors,
    Brightness? brightness,
    Color? scaffoldBackgroundColor,
    TextTheme? textTheme,
    AppBarTheme? appBarTheme,
    IconThemeData? iconTheme,
    ButtonThemeData? buttonTheme,
    ElevatedButtonThemeData? elevatedButtonTheme,
    InputDecorationTheme? inputDecorationTheme,
    FloatingActionButtonThemeData? floatingActionButtonTheme,
    BottomNavigationBarThemeData? bottomNavigationBarTheme,
    CardTheme? cardTheme,
    DividerThemeData? dividerTheme,
    CheckboxThemeData? checkboxTheme,
    RadioThemeData? radioTheme,
    SwitchThemeData? switchTheme,
    TabBarTheme? tabBarTheme,
    DialogTheme? dialogTheme,
    BottomSheetThemeData? bottomSheetTheme,
    ListTileThemeData? listTileTheme,
    SnackBarThemeData? snackBarTheme,
    TextButtonThemeData? textButtonTheme,
    OutlinedButtonThemeData? outlinedButtonTheme,

    // Adicione mais conforme necessário
  })  : _themeData = ThemeData(
          primaryColor: primaryColor,
          colorScheme: colorScheme,
          brightness: brightness,
          scaffoldBackgroundColor: scaffoldBackgroundColor,
          textTheme: textTheme,
          appBarTheme: appBarTheme,
          iconTheme: iconTheme,
          buttonTheme: buttonTheme,
          elevatedButtonTheme: elevatedButtonTheme,
          inputDecorationTheme: inputDecorationTheme,
          floatingActionButtonTheme: floatingActionButtonTheme,
          bottomNavigationBarTheme: bottomNavigationBarTheme,
          cardTheme: cardTheme,
          dividerTheme: dividerTheme,
          checkboxTheme: checkboxTheme,
          radioTheme: radioTheme,
          switchTheme: switchTheme,
          tabBarTheme: tabBarTheme,
          dialogTheme: dialogTheme,
          bottomSheetTheme: bottomSheetTheme,
          listTileTheme: listTileTheme,
          snackBarTheme: snackBarTheme,
          textButtonTheme: textButtonTheme,
          outlinedButtonTheme: outlinedButtonTheme,
        ),
        _colors = colors;
}
