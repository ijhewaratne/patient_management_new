import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Database is opened after PIN authentication in lock_screen / setup_wizard.
  runApp(
    const ProviderScope(
      child: MindRecordApp(),
    ),
  );
}
