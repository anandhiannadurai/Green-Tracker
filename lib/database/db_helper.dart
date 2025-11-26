import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'crop_model.dart';
import '../models/guidance_model.dart';

class DBHelper {
  // Singleton instance
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  // Database getter
  Future<Database> get db async {
    _db ??= await initDb();
    return _db!;
  }

  // Initialize database
  Future<Database> initDb() async {
    String path = join(await getDatabasesPath(), 'farm_tracker.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        // Create crops table
        await db.execute('''
          CREATE TABLE crops(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            type TEXT,
            date TEXT,
            quantity INTEGER,
            notes TEXT
          )
        ''');

        // Create guidance steps table
        await db.execute('''
          CREATE TABLE guidance_steps (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            cropName TEXT,
            stepNumber INTEGER,
            stepDescription TEXT,
            status TEXT,
            reason TEXT,
            timestamp TEXT
          )
        ''');
      },
    );
  }

  // ==================== CROP FUNCTIONS ====================

  Future<int> insertCrop(Crop crop) async {
    final dbClient = await db;
    return await dbClient.insert('crops', crop.toMap());
  }

  Future<List<Crop>> getCrops() async {
    final dbClient = await db;
    final List<Map<String, dynamic>> maps = await dbClient.query('crops');
    return List.generate(maps.length, (i) => Crop.fromMap(maps[i]));
  }

  Future<int> updateCrop(Crop crop) async {
    final dbClient = await db;
    return await dbClient.update(
      'crops',
      crop.toMap(),
      where: 'id = ?',
      whereArgs: [crop.id],
    );
  }

  Future<int> deleteCrop(int id) async {
    final dbClient = await db;
    return await dbClient.delete('crops', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearCrops() async {
    final dbClient = await db;
    await dbClient.delete('crops');
  }

  // ==================== GUIDANCE FUNCTIONS ====================

  Future<int> insertGuidanceStep(GuidanceStep step) async {
    final dbClient = await db;
    return await dbClient.insert('guidance_steps', step.toMap());
  }

  Future<List<GuidanceStep>> getStepsForCrop(String cropName) async {
    final dbClient = await db;
    final List<Map<String, dynamic>> maps = await dbClient.query(
      'guidance_steps',
      where: 'cropName = ?',
      whereArgs: [cropName],
      orderBy: 'stepNumber ASC',
    );
    return List.generate(maps.length, (i) => GuidanceStep.fromMap(maps[i]));
  }

  Future<int> updateGuidanceStep(GuidanceStep step) async {
    final dbClient = await db;
    return await dbClient.update(
      'guidance_steps',
      step.toMap(),
      where: 'id = ?',
      whereArgs: [step.id],
    );
  }

  Future<int> deleteGuidanceStepsForCrop(String cropName) async {
    final dbClient = await db;
    return await dbClient.delete(
      'guidance_steps',
      where: 'cropName = ?',
      whereArgs: [cropName],
    );
  }

  Future<void> clearGuidanceSteps() async {
    final dbClient = await db;
    await dbClient.delete('guidance_steps');
  }
}
