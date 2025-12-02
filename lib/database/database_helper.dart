import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:bcrypt/bcrypt.dart';
import '../models/travel_plan_model.dart';
import '../models/feedback_model.dart';
import '../models/admin_data_model.dart';
import '../models/activity_model.dart';
import '../models/saved_place_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    String path = join(await getDatabasesPath(), 'app_database.db');
    return await openDatabase(
      path,
      version: 9, // Tetap versi 9
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''CREATE TABLE IF NOT EXISTS users (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      username TEXT UNIQUE,
      password TEXT,
      profilePicturePath TEXT
    )''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS plans (
        id INTEGER PRIMARY KEY AUTOINCREMENT, 
        userId INTEGER, 
        title TEXT, 
        destination TEXT, 
        date TEXT, 
        notes TEXT,
        startTime TEXT, 
        budgetAmount REAL,
        budgetCurrency TEXT,
        FOREIGN KEY (userId) REFERENCES users (id)
      )
    ''');

    await db.execute('''CREATE TABLE IF NOT EXISTS feedback (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      userId INTEGER,
      suggestion TEXT,
      impression TEXT,
      FOREIGN KEY (userId) REFERENCES users (id)
    )''');

    await db.execute('''CREATE TABLE IF NOT EXISTS activities (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      planId INTEGER,
      dayNumber INTEGER,
      time TEXT,
      description TEXT,
      FOREIGN KEY (planId) REFERENCES plans (id) ON DELETE CASCADE
    )''');

    await db.execute('''CREATE TABLE IF NOT EXISTS saved_places (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      userId INTEGER,
      name TEXT,
      province TEXT,
      description TEXT,
      imageUrl TEXT,
      FOREIGN KEY (userId) REFERENCES users (id)
    )''');
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''CREATE TABLE IF NOT EXISTS feedback (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        suggestion TEXT,
        impression TEXT,
        FOREIGN KEY (userId) REFERENCES users (id)
      )''');
    }
    if (oldVersion < 3) {
      await db.execute('''CREATE TABLE IF NOT EXISTS activities (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        planId INTEGER,
        dayNumber INTEGER,
        time TEXT,
        description TEXT,
        FOREIGN KEY (planId) REFERENCES plans (id) ON DELETE CASCADE
      )''');
    }
    if (oldVersion < 4) {
      try {
        await db.execute('ALTER TABLE users ADD COLUMN profilePicturePath TEXT');
      } catch (e) {
        print("Peringatan: Gagal menambah profilePicturePath. $e");
      }
    }
    if (oldVersion < 6) {
      try {
        await db.execute('''CREATE TABLE IF NOT EXISTS saved_places (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          userId INTEGER,
          name TEXT,
          province TEXT,
          description TEXT,
          imageUrl TEXT,
          FOREIGN KEY (userId) REFERENCES users (id)
        )''');
      } catch (e) {
        print("Peringatan: Gagal membuat saved_places. $e");
      }
    }
    if (oldVersion < 7) {
      try {
        await db.execute('ALTER TABLE plans ADD COLUMN startTime TEXT');
      } catch (e) {
        print("Peringatan: Gagal menambah startTime. $e");
      }
    }
    if (oldVersion < 9) {
      try {
        await db.execute('ALTER TABLE plans ADD COLUMN budgetAmount REAL');
        await db.execute('ALTER TABLE plans ADD COLUMN budgetCurrency TEXT');
      } catch (e) {
        print("Peringatan: Gagal menambah kolom budget (mungkin sudah ada). $e");
      }
    }
  }



  Future<int> insertUser(Map<String, dynamic> row) async {
    Database db = await database;
    return await db.insert('users', row);
  }


  Future<Map<String, dynamic>?> getUser(String username, String password) async {
    Database db = await database;
    var res = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );
    return res.isNotEmpty ? res.first : null;
  }


  Future<Map<String, dynamic>?> getUserByUsername(String username) async {
    Database db = await database;
    var res = await db.query('users', where: 'username = ?', whereArgs: [username]);
    return res.isNotEmpty ? res.first : null;
  }

  // ===========================================================
  // ================== PLANS CRUD =============================
  // ===========================================================

  Future<int> insertPlan(TravelPlan plan) async {
    Database db = await database;
    return await db.insert('plans', plan.toMap());
  }

  Future<List<TravelPlan>> getPlans(int userId) async {
    Database db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('plans', where: 'userId = ?', whereArgs: [userId]);
    return List.generate(maps.length, (i) => TravelPlan.fromMap(maps[i]));
  }

  Future<int> updatePlan(TravelPlan plan) async {
    Database db = await database;
    return await db.update('plans', plan.toMap(), where: 'id = ?', whereArgs: [plan.id]);
  }

  Future<int> deletePlan(int id) async {
    Database db = await database;
    return await db.delete('plans', where: 'id = ?', whereArgs: [id]);
  }

  // ===========================================================
  // ================== FEEDBACK CRUD ==========================
  // ===========================================================

  Future<int> insertFeedback(FeedbackModel feedback) async {
    final db = await database;
    final existing = await getFeedbackForUser(feedback.userId);
    if (existing.isNotEmpty) {
      return await db.update(
        'feedback',
        feedback.toMap(),
        where: 'userId = ?',
        whereArgs: [feedback.userId],
      );
    } else {
      return await db.insert('feedback', feedback.toMap());
    }
  }

  Future<List<FeedbackModel>> getFeedbackForUser(int userId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('feedback', where: 'userId = ?', whereArgs: [userId]);
    return List.generate(
      maps.length,
      (i) => FeedbackModel(
        id: maps[i]['id'],
        userId: maps[i]['userId'],
        suggestion: maps[i]['suggestion'],
        impression: maps[i]['impression'],
      ),
    );
  }

  // ===========================================================
  // ================== ADMIN & UTILITIES ======================
  // ===========================================================

  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await database;
    return await db.query('users', where: 'username != ?', whereArgs: ['admin']);
  }

  Future<List<Map<String, dynamic>>> getAllPlansWithUserDetails() async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.rawQuery('''
      SELECT p.*, u.username
      FROM plans p
      INNER JOIN users u ON p.userId = u.id
    ''');
    return result;
  }

  Future<List<FeedbackWithUser>> getAllFeedbackWithUsers() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT f.suggestion, f.impression, u.username
      FROM feedback f
      INNER JOIN users u ON f.userId = u.id
    ''');
    return List.generate(
      maps.length,
      (i) => FeedbackWithUser(
        suggestion: maps[i]['suggestion'],
        impression: maps[i]['impression'],
        username: maps[i]['username'],
      ),
    );
  }

  // ===========================================================
  // ================== ACTIVITIES CRUD ========================
  // ===========================================================

  Future<int> insertActivity(Activity activity) async {
    final db = await database;
    return await db.insert('activities', activity.toMap());
  }

  Future<List<Activity>> getActivitiesForPlan(int planId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'activities',
      where: 'planId = ?',
      whereArgs: [planId],
      orderBy: 'dayNumber, time',
    );
    return List.generate(maps.length, (i) => Activity.fromMap(maps[i]));
  }

  Future<int> deleteActivitiesForPlan(int planId) async {
    final db = await database;
    return await db.delete('activities', where: 'planId = ?', whereArgs: [planId]);
  }

  // ===========================================================
  // ================== USER PROFILE & SAVED PLACES ============
  // ===========================================================

  Future<int> updateUserProfilePicture(int userId, String path) async {
    final db = await database;
    return await db.update(
      'users',
      {'profilePicturePath': path},
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  Future<Map<String, dynamic>?> getUserById(int userId) async {
    final db = await database;
    final maps = await db.query('users', where: 'id = ?', whereArgs: [userId]);
    if (maps.isNotEmpty) return maps.first;
    return null;
  }

  Future<int> insertSavedPlace(SavedPlace place) async {
    final db = await database;
    return await db.insert('saved_places', place.toMap());
  }

  Future<List<SavedPlace>> getSavedPlaces(int userId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'saved_places',
      where: 'userId = ?',
      whereArgs: [userId],
    );
    return List.generate(maps.length, (i) => SavedPlace.fromMap(maps[i]));
  }

  Future<int> deleteSavedPlace(int id) async {
    final db = await database;
    return await db.delete('saved_places', where: 'id = ?', whereArgs: [id]);
  }

  Future<SavedPlace?> getSavedPlaceByName(int userId, String placeName) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'saved_places',
      where: 'userId = ? AND name = ?',
      whereArgs: [userId, placeName],
    );
    if (maps.isNotEmpty) {
      return SavedPlace.fromMap(maps.first);
    }
    return null;
  }
}
