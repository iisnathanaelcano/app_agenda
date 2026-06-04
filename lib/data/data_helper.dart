import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/tarea.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('agenda.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 3,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tareas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        fecha TEXT NOT NULL,
        completada INTEGER NOT NULL,
        materia TEXT NOT NULL,
        prioridad TEXT NOT NULL,
        tipo_tarea TEXT NOT NULL,
        color_estrella INTEGER NOT NULL
      )
    ''');
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 3) {
      await db.execute('DROP TABLE IF EXISTS tareas');
      await _createDB(db, newVersion);
    }
  }

  // 1. INSERTAR TAREA
  Future<int> insertarTarea(Tarea tarea) async {
    final db = await instance.database;
    return await db.insert('tareas', tarea.toMap());
  }

  // 2. LEER TODAS LAS TAREAS
  Future<List<Tarea>> leerTodasLasTareas() async {
    final db = await instance.database;
    final result = await db.query('tareas');

    return result.map((json) => Tarea.fromMap(json)).toList();
  }

  // 3. ACTUALIZAR TAREA
  Future<int> actualizarTarea(Tarea tarea) async {
    final db = await instance.database;
    return await db.update(
      'tareas',
      tarea.toMap(),
      where: 'id = ?',
      whereArgs: [tarea.id],
    );
  }

  // 4. ELIMINAR TAREA
  Future<int> eliminarTarea(int id) async {
    final db = await instance.database;
    return await db.delete(
      'tareas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}