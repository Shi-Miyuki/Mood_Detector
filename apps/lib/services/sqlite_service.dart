import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SQLiteService {
  static Database? _db;

  // INIT DB
  static Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'diary.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE diary (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            text TEXT,
            mood TEXT,
            confidence REAL,
            date TEXT
          )
        ''');
      },
    );
  }

  // CREATE
  static Future<void> insertDiary({
    required String text,
    required String mood,
    required double confidence,
  }) async {
    final dbClient = await db;

    await dbClient.insert("diary", {
      "text": text,
      "mood": mood,
      "confidence": confidence,
      "date": DateTime.now().toIso8601String(),
    });
  }

  // READ
  static Future<List<Map<String, dynamic>>> getDiaries() async {
    final dbClient = await db;
    return dbClient.query("diary", orderBy: "id DESC");
  }

  // UPDATE
  static Future<void> updateDiary(int id, String newText) async {
    final dbClient = await db;

    await dbClient.update(
      "diary",
      {"text": newText},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  // DELETE
  static Future<void> deleteDiary(int id) async {
    final dbClient = await db;

    await dbClient.delete(
      "diary",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}