import 'package:hive/hive.dart';

part 'order.g.dart';

@HiveType(typeId: 0)
class Order extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String customerName;

  @HiveField(2)
  final List<String> items;

  @HiveField(3)
  final double total;

  @HiveField(4)
  final DateTime date;

  @HiveField(5)
  final String status;

  Order({
    required this.id,
    required this.customerName,
    required this.items,
    required this.total,
    required this.date,
    required this.status,
  });
}
