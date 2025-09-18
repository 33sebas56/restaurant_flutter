import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/hive_service.dart';
import '../constants/colors.dart';
import '../widgets/order_card.dart';

class OrdersScreen extends StatefulWidget {
  @override
  _OrdersScreenState createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  List<Order> orders = [];

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  void _loadOrders() {
    setState(() {
      orders = HiveService.getAllOrders();
    });
  }

  void _addSampleOrder() {
    final newOrder = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      customerName: 'Cliente ${orders.length + 1}',
      items: ['Hamburguesa Clásica', 'Limonada Natural'],
      total: 20000.0,
      date: DateTime.now(),
      status: 'Pendiente',
    );

    HiveService.addOrder(newOrder);
    _loadOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pedidos'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _addSampleOrder,
          ),
        ],
      ),
      body: orders.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: 80,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No hay pedidos',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _addSampleOrder,
                    child: Text('Agregar pedido de prueba'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                return OrderCard(
                  order: orders[index],
                  onStatusChanged: () => _loadOrders(),
                );
              },
            ),
    );
  }
}