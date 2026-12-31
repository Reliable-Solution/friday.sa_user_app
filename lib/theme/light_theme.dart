import 'package:flutter/material.dart';
import 'package:friday_sa/util/app_constants.dart';

ThemeData light({final Color color = const Color(0xFF1B8A29)}) => ThemeData(
  fontFamily: AppConstants.fontFamily,
  fontFamilyFallback: AppConstants.fontFamilyFallback,
  primaryColor: color,
  secondaryHeaderColor: const Color(0xFF1ED7AA),
  disabledColor: const Color(0xFFBABFC4),
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  hintColor: const Color(0xFF9F9F9F),
  cardColor: Colors.white,
  shadowColor: Colors.black.withValues(alpha: 0.05),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: color),
  ),
  colorScheme: ColorScheme.light(
    primary: color,
    secondary: color,
  ).copyWith(surface: Colors.white).copyWith(error: const Color(0xFFE84D4F)),
  popupMenuTheme: const PopupMenuThemeData(
    color: Colors.white,
    surfaceTintColor: Colors.white,
  ),
  dialogTheme: const DialogThemeData(
    surfaceTintColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(24)),
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  bottomAppBarTheme: const BottomAppBarThemeData(
    surfaceTintColor: Colors.white,
    height: 60,
    padding: EdgeInsets.symmetric(vertical: 5),
  ),
  dividerTheme: const DividerThemeData(
    thickness: 0.2,
    color: Color(0xFFA0A4A8),
  ),
  tabBarTheme: const TabBarThemeData(dividerColor: Colors.transparent),
  appBarTheme: const AppBarTheme(
    surfaceTintColor: Colors.transparent,
    scrolledUnderElevation: 0,
  ),
);
