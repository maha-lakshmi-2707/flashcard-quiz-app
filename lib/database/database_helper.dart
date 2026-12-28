
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Create a single database helper instance
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // Get database
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('flashcards.db');
    return _database!;
  }

  // Initialize database
  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Create flashcards table
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE flashcards (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        question TEXT NOT NULL,
        answer TEXT NOT NULL
      )
    ''');
  }


  // INSERT: Add a new flashcard
  Future<int> insertFlashcard(Map<String, dynamic> data) async {
    final db = await database;

    return await db.insert(
      'flashcards',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ: Get all flashcards
  Future<List<Map<String, dynamic>>> getFlashcards() async {
    final db = await database;

    return await db.query('flashcards', orderBy: 'id DESC');
  }

  // UPDATE: Edit an existing flashcard
  Future<int> updateFlashcard(int id, Map<String, dynamic> data) async {
    final db = await database;

    return await db.update(
      'flashcards',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE: Remove a flashcard
  Future<int> deleteFlashcard(int id) async {
    final db = await database;

    return await db.delete(
      'flashcards',
      where: 'id = ?',
      whereArgs: [id],
    );
  }


Future<void> insertDefaultFlashcardsIfEmpty() async {
  final db = await database;

  final existingCards = await db.query('flashcards');

  if (existingCards.isEmpty) {
    await db.insert('flashcards', {
      'question': 'What is Flutter?',
      'answer': 'Flutter is a UI framework developed by Google.',
    });

    await db.insert('flashcards', {
      'question': 'What is Dart?',
      'answer': 'Dart is the programming language used by Flutter.',
    });

    await db.insert('flashcards', {
      'question': 'What is a Widget?',
      'answer': 'A widget is a basic building block of Flutter UI.',
    });

    await db.insert('flashcards', {
      'question': 'What is MySQL?',
      'answer': 'MySQL is a relational database management system.',
    });

    await db.insert('flashcards', {
      'question': 'What is API?',
      'answer': 'API allows two software applications to communicate.',
    });
  }
}

}

