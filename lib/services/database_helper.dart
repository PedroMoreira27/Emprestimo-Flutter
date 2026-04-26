import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/emprestimo.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'emprestimos.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE emprestimos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        valorEmprestimo REAL,
        numeroConta INTEGER,
        banco TEXT,
        taxaJuros REAL,
        valorTotal REAL
      )
    ''');
  }

  Future<int> insertEmprestimo(Emprestimo emprestimo) async {
    Database db = await database;
    return await db.insert('emprestimos', emprestimo.toMap());
  }

  Future<List<Emprestimo>> getEmprestimos() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('emprestimos');
    return List.generate(maps.length, (i) {
      return Emprestimo.fromMap(maps[i]);
    });
  }

  Future<int> updateEmprestimo(Emprestimo emprestimo) async {
    Database db = await database;
    return await db.update(
      'emprestimos',
      emprestimo.toMap(),
      where: 'id = ?',
      whereArgs: [emprestimo.id],
    );
  }

  Future<int> deleteEmprestimo(int id) async {
    Database db = await database;
    return await db.delete('emprestimos', where: 'id = ?', whereArgs: [id]);
  }
}
