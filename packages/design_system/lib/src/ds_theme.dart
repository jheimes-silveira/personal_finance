
import 'package:flutter/material.dart';
import '../design_system.dart';

class DsTheme {
  final ThemeData _themeData;
  final DsColors _colors;
  final DsTextTheme _textTheme;

  ThemeData get data => _themeData;
  DsColors get colors => _colors;
  DsTextTheme get textTheme => _textTheme;

  DsTheme({
    Color? primaryColor,
    ColorScheme? colorScheme,
    required DsColors colors,
    required DsTextTheme textTheme,
    Brightness? brightness,
    Color? scaffoldBackgroundColor,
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
          textTheme: textTheme.toTextTheme(),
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
        _colors = colors,
        _textTheme = textTheme;
}
