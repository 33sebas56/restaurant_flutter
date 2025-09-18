import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/menu_item.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('menu.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE menu_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        price REAL NOT NULL,
        category TEXT NOT NULL
      )
    ''');

    await _insertSampleData(db);
  }

  Future _insertSampleData(Database db) async {
    final sampleItems = [
      {'name': 'Hamburguesa Clásica', 'description': 'Carne, lechuga, tomate, queso', 'price': 15000.0, 'category': 'Principales'},
      {'name': 'Pizza Margarita', 'description': 'Tomate, mozzarella, albahaca', 'price': 25000.0, 'category': 'Principales'},
      {'name': 'Ensalada César', 'description': 'Lechuga, pollo, crutones, parmesano', 'price': 12000.0, 'category': 'Ensaladas'},
      {'name': 'Limonada Natural', 'description': 'Limón fresco con agua', 'price': 5000.0, 'category': 'Bebidas'},
      {'name': 'Brownie con Helado', 'description': 'Brownie caliente con helado de vainilla', 'price': 8000.0, 'category': 'Postres'},
    ];

    for (var item in sampleItems) {
      await db.insert('menu_items', item);
    }
  }

  Future<List<MenuItem>> getMenuItems() async {
    final db = await instance.database;
    final result = await db.query('menu_items');
    return result.map((map) => MenuItem.fromMap(map)).toList();
  }

  Future<List<MenuItem>> getMenuItemsByCategory(String category) async {
    final db = await instance.database;
    final result = await db.query(
      'menu_items',
      where: 'category = ?',
      whereArgs: [category],
    );
    return result.map((map) => MenuItem.fromMap(map)).toList();
  }

  Future<int> insertMenuItem(MenuItem item) async {
    final db = await instance.database;
    return await db.insert('menu_items', item.toMap());
  }
}
