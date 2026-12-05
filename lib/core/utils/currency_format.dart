import 'package:intl/intl.dart';

abstract final class CurrencyFormat {
  static final rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );
}
