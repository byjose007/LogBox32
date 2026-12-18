import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:logbox/l10n/gen/app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

final _num1 = NumberFormat('#,##0.0', 'es');
final _num0 = NumberFormat('#,##0', 'es');
final _money = NumberFormat.currency(locale: 'es', symbol: r'$', decimalDigits: 2);

String n1(num v) => _num1.format(v);
String n0(num v) => _num0.format(v);
String money(num v) => _money.format(v);
String dateTime(DateTime d) => DateFormat('d MMM, HH:mm', 'es').format(d);
String dateOnly(DateTime d) => DateFormat('d MMM y', 'es').format(d);
String timeOnly(DateTime d) => DateFormat('HH:mm:ss', 'es').format(d);

String duration(int seconds) {
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  return h > 0 ? '$h h ${m.toString().padLeft(2, '0')} min' : '$m min';
}
