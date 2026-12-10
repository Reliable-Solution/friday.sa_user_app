import 'package:flutter/material.dart';
import 'package:friday_sa/util/app_constants.dart';

ThemeData dark({final Color color = const Color(0xFF1B8A29)}) => ThemeData(
  fontFamily: AppConstants.fontFamily,
  primaryColor: color,
  secondaryHeaderColor: color,
  disabledColor: const Color(0xFF6B7280),
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF0F1015),
  canvasColor: const Color(0xFF0F1015),
  hintColor: const Color(0xFF9CA3AF),
  cardColor: const Color(0xFF181920),
  shadowColor: Colors.black.withValues(alpha: 0.5),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Color(0xFFE5E7EB)),
    bodyLarge: TextStyle(color: Colors.white),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: color),
  ),
  colorScheme: ColorScheme.dark(
    primary: color,
    secondary: color,
    surface: const Color(0xFF0F1015),
    error: const Color(0xFFFF4B4B),
    onSurface: Colors.white,
    onPrimary: Colors.white,
  ),
  popupMenuTheme: const PopupMenuThemeData(
    color: Color(0xFF1E1F2A),
    surfaceTintColor: Color(0xFF1E1F2A),
  ),
  dialogTheme: const DialogThemeData(
    backgroundColor: Color(0xFF181920),
    surfaceTintColor: Colors.transparent,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(500)),
  ),
  bottomAppBarTheme: const BottomAppBarThemeData(
    color: Color(0xFF14151B),
    surfaceTintColor: Colors.transparent,
    height: 60,
    padding: EdgeInsets.symmetric(vertical: 5),
  ),
  dividerTheme: const DividerThemeData(
    thickness: 0.8,
    color: Color(0xFF222430),
  ),
  checkboxTheme: CheckboxThemeData(
    checkColor: WidgetStateProperty.all(Colors.white),
    fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
      if (states.contains(WidgetState.selected)) {
        return color;
      }
      return Colors.transparent;
    }),
    side: const BorderSide(color: Color(0xFF6B7280), width: 1.5),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  ),
  tabBarTheme: const TabBarThemeData(dividerColor: Colors.transparent),
  appBarTheme: const AppBarTheme(
    surfaceTintColor: Colors.transparent,
    scrolledUnderElevation: 0,
  ),
);
