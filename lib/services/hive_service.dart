import 'package:hive/hive.dart';
import '../models/order.dart';

class HiveService {
  static Box<Order> get _ordersBox => Hive.box<Order>('orders');

  static Future<void> addOrder(Order order) async {
    await _ordersBox.put(order.id, order);
  }

  static List<Order> getAllOrders() {
    return _ordersBox.values.toList();
  }

  static Future<void> updateOrderStatus(String orderId, String status) async {
    final order = _ordersBox.get(orderId);
    if (order != null) {
      final updatedOrder = Order(
        id: order.id,
        customerName: order.customerName,
        items: order.items,
        total: order.total,
        date: order.date,
        status: status,
      );
      await _ordersBox.put(orderId, updatedOrder);
    }
  }

  static Future<void> deleteOrder(String orderId) async {
    await _ordersBox.delete(orderId);
  }
}