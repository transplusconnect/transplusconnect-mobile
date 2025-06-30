import 'package:intl/intl.dart';

String formatDateTime(DateTime date) {
  return DateFormat("d MMMM y HH:mm", 'fr_FR').format(date);
}