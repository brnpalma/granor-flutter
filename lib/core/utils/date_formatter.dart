import 'package:intl/intl.dart';

final _monthYear = DateFormat('MMMM yyyy', 'pt_BR');
final _shortDate = DateFormat('dd/MM/yyyy', 'pt_BR');
final _dayMonth = DateFormat('dd/MM', 'pt_BR');

String formatMonthYear(DateTime date) =>
    _monthYear.format(date).replaceFirstMapped(
      RegExp(r'^\w'),
      (m) => m.group(0)!.toUpperCase(),
    );

String formatShortDate(DateTime date) => _shortDate.format(date);
String formatDayMonth(DateTime date) => _dayMonth.format(date);
