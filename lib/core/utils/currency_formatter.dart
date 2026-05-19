import 'package:intl/intl.dart';

final _brl = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

String formatBRL(double value) => _brl.format(value);

String formatBRLSigned(double value) =>
    value >= 0 ? '+${_brl.format(value)}' : _brl.format(value);

String hiddenBalance() => 'R\$ ---';
