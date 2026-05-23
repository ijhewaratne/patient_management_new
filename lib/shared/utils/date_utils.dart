import 'package:intl/intl.dart';

final _dateFormat = DateFormat('dd/MM/yyyy');
final _dateTimeFormat = DateFormat('dd/MM/yyyy HH:mm');
final _monthYearFormat = DateFormat('MMM yyyy');

String formatDate(DateTime? d) => d == null ? '—' : _dateFormat.format(d);
String formatDateTime(DateTime? d) =>
    d == null ? '—' : _dateTimeFormat.format(d);
String formatMonthYear(DateTime d) => _monthYearFormat.format(d);

int ageFromDob(DateTime dob) {
  final now = DateTime.now();
  int age = now.year - dob.year;
  if (now.month < dob.month ||
      (now.month == dob.month && now.day < dob.day)) {
    age--;
  }
  return age;
}
