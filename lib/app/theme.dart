import 'package:flutter/material.dart';

class AppTheme {
  static const _seedColor = Color(0xFF1A6B8A); // Teal-blue, clinical feel

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(centerTitle: false),
        cardTheme: CardThemeData(
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(centerTitle: false),
        cardTheme: CardThemeData(
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
        ),
      );

  // Drug class colours for the medication timeline
  static Color drugClassColor(String drugClass, {bool dark = false}) {
    final colors = {
      'antipsychotic': Colors.blue,
      'mood_stabiliser': Colors.green,
      'antidepressant': Colors.amber,
      'anxiolytic': Colors.orange,
      'benzodiazepine': Colors.deepOrange,
      'sedative_hypnotic': Colors.purple,
      'hypnotic': Colors.purple,
      'antihistamine': Colors.pink,
      'anticholinergic': Colors.teal,
      'stimulant': Colors.red,
      'other': Colors.grey,
    };
    return colors[drugClass] ?? Colors.grey;
  }
}
