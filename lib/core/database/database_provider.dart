import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'database.dart';

// Null until the user authenticates and the encrypted database is opened.
final databaseProvider = StateProvider<AppDatabase?>((ref) => null);
