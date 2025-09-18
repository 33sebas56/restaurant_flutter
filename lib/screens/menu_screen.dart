import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import '../services/database_service.dart';
import '../constants/colors.dart';
import '../widgets/menu_card.dart';

class MenuScreen extends StatefulWidget {
  @override
  _MenuScreenState createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  List<MenuItem> menuItems = [];
  String selectedCategory = 'Todos';
  final categories = ['Todos', 'Principales', 'Ensaladas', 'Bebidas', 'Postres'];

  @override
  void initState() {
    super.initState();
    _loadMenuItems();
  }

  Future<void> _loadMenuItems() async {
    final items = await DatabaseService.instance.getMenuItems();
    setState(() {
      menuItems = items;
    });
  }

  List<MenuItem> get filteredItems {
    if (selectedCategory == 'Todos') {
      return menuItems;
    }
    return menuItems.where((item) => item.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menú'),
      ),
      body: Column(
        children: [
          Container(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: AppColors.secondary,
                    backgroundColor: Colors.white,
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                return MenuCard(menuItem: filteredItems[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}