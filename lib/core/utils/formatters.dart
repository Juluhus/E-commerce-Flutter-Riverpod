import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static final NumberFormat _euro = NumberFormat.currency(
    locale: 'fr_FR',
    symbol: '€',
  );

  static String euro(double amount) => _euro.format(amount);

  static String itemCount(int count) {
    if (count <= 1) return '$count article';
    return '$count articles';
  }

  static String productCount(int count) {
    if (count <= 1) return '$count produit';
    return '$count produits';
  }
}
