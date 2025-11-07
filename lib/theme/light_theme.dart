import 'package:flutter/material.dart';

ThemeData light({Color color = const Color(0xff698F3F)}) => ThemeData(
      fontFamily: 'Roboto',
      primaryColor: Color(0xff698F3F),
      primaryColorDark: Color(0xff486D2F),
      secondaryHeaderColor: Color(0xFF535F70),
      disabledColor: Color(0xFFACABAB),
      brightness: Brightness.light,
      hintColor: Color(0xFF9F9F9F),
      cardColor: Colors.white,
      colorScheme: ColorScheme.light(
          primary: Color(0xff698F3F), secondary: Color(0xff698F3F)),
      textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: Color(0xff698F3F))),
    );
