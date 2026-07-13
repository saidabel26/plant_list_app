import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final database = openDatabase(
    join(await getDatabasesPath(), 'plants_database.db'),
    onCreate: (db, version) {
      return db.execute(
        'CREATE TABLE plants(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)',
      );
    },
    version: 1,
  );

  runApp(PlantApp(database: database));
}

class PlantApp extends StatelessWidget {
  final Future<Database> database;

  const PlantApp({super.key, required this.database});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plantas',
      theme: ThemeData(primarySwatch: Colors.green),
      home: PlantListScreen(database: database),
    );
  }
}

class PlantListScreen extends StatefulWidget {
  final Future<Database> database;

  const PlantListScreen({super.key, required this.database});

  @override
  State<PlantListScreen> createState() => _PlantListScreenState();
}

class _PlantListScreenState extends State<PlantListScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> _plants = [];

  @override
  void initState() {
    super.initState();
    _loadPlants();
  }

  Future<void> _loadPlants() async {
    final db = await widget.database;
    final List<Map<String, Object?>> maps = await db.query('plants');
    setState(() {
      _plants = maps;
    });
  }

  Future<void> _addPlant(String name) async {
    if (name.isEmpty) return;
    final db = await widget.database;
    await db.insert(
      'plants',
      {'name': name},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _controller.clear();
    _loadPlants();
  }

  Future<void> _deletePlant(int id) async {
    final db = await widget.database;
    await db.delete(
      'plants',
      where: 'id = ?',
      whereArgs: [id],
    );
    _loadPlants();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Plantas'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Nombre de la planta',
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => _addPlant(_controller.text),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _plants.length,
              itemBuilder: (context, index) {
                final plant = _plants[index];
                return ListTile(
                  title: Text(plant['name']),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deletePlant(plant['id']),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
