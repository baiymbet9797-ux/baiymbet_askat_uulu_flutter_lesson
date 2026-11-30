import 'product.dart';

class MarketOrder {
  final Map<SauceProduct, int> items;
  final String id;
  final String clientName;
  final String clientPoint;
  final String phone;
  final int totalSum;
  final DateTime date;
  bool isCompleted;

  MarketOrder({
    required this.id,
    required this.clientName,
    required this.clientPoint,
    required this.phone,
    required this.totalSum,
    required this.date,
    required this.items,
    this.isCompleted = false});
}
