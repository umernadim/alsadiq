import 'package:intl/intl.dart';

abstract final class DateFormatter {
  static final DateFormat _shortDate = DateFormat('dd MMM yyyy');
  static final DateFormat _dateTime = DateFormat('dd MMM, hh:mm a');
  static final DateFormat _monthYear = DateFormat('MMMM yyyy');

  static String shortDate(DateTime date) => _shortDate.format(date);
  static String dateTime(DateTime date) => _dateTime.format(date);
  static String monthYear(DateTime date) => _monthYear.format(date);
}
