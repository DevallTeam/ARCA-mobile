import 'package:intl/intl.dart';

final _dateTime = DateFormat('dd/MM/yyyy HH:mm', 'es');
final _date = DateFormat('dd MMM yyyy', 'es');

String formatDateTime(DateTime d) => _dateTime.format(d.toLocal());
String formatDate(DateTime d) => _date.format(d.toLocal());
