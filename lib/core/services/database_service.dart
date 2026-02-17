import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../constants/app_config.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, AppConfig.dbName);

    return openDatabase(
      path,
      version: AppConfig.dbVersion,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    // User profile
    await db.execute('''
      CREATE TABLE user_profile (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        language TEXT NOT NULL DEFAULT 'en',
        latitude REAL,
        longitude REAL,
        location_name TEXT,
        experience_level TEXT DEFAULT 'beginner',
        created_at TEXT NOT NULL DEFAULT (datetime('now')),
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      )
    ''');

    // User's selected crops
    await db.execute('''
      CREATE TABLE user_crops (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        crop_id TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES user_profile(id)
      )
    ''');

    // Offline crop knowledge base
    await db.execute('''
      CREATE TABLE crops (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        category TEXT,
        planting_season TEXT,
        harvest_time TEXT,
        water_needs TEXT,
        soil_type TEXT,
        common_pests TEXT,
        organic_solutions TEXT,
        tips TEXT,
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      )
    ''');

    // Chat history
    await db.execute('''
      CREATE TABLE chat_messages (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        role TEXT NOT NULL,
        content TEXT NOT NULL,
        timestamp TEXT NOT NULL DEFAULT (datetime('now'))
      )
    ''');
  }

  // --- User Profile ---

  Future<int> saveUserProfile(Map<String, dynamic> profile) async {
    final db = await database;
    return db.insert('user_profile', profile,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<Map<String, dynamic>?> getUserProfile() async {
    final db = await database;
    final results = await db.query('user_profile', limit: 1);
    return results.isNotEmpty ? results.first : null;
  }

  // --- Chat Messages ---

  Future<void> saveChatMessage(String role, String content) async {
    final db = await database;
    await db.insert('chat_messages', {
      'role': role,
      'content': content,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getChatHistory({int limit = 50}) async {
    final db = await database;
    return db.query('chat_messages',
        orderBy: 'timestamp DESC', limit: limit);
  }

  Future<void> clearChatHistory() async {
    final db = await database;
    await db.delete('chat_messages');
  }

  // --- Crops ---

  Future<List<Map<String, dynamic>>> getAllCrops() async {
    final db = await database;
    return db.query('crops', orderBy: 'name ASC');
  }

  Future<Map<String, dynamic>?> getCropById(String id) async {
    final db = await database;
    final results = await db.query('crops', where: 'id = ?', whereArgs: [id]);
    return results.isNotEmpty ? results.first : null;
  }

  Future<void> insertCrops(List<Map<String, dynamic>> crops) async {
    final db = await database;
    final batch = db.batch();
    for (final crop in crops) {
      batch.insert('crops', crop, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }
}
