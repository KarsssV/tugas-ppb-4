import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/quote.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // Getter - kalau database belum ada, baru dibuat
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('quotes.db');
    return _database!;
  }

  // Inisialisasi database
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Buat tabel saat pertama kali
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE quotes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        book_title TEXT NOT NULL,
        quote_text TEXT NOT NULL,
        page TEXT,
        character TEXT,
        created_at TEXT NOT NULL
      )
    ''');
  }

  // CREATE - simpan quote baru
  Future<Quote> insertQuote(Quote quote) async {
    final db = await instance.database;
    final id = await db.insert('quotes', quote.toMap());
    return quote;
  }

  // READ - ambil semua quote, terbaru duluan
  Future<List<Quote>> getAllQuotes() async {
    final db = await instance.database;
    final result = await db.query(
      'quotes',
      orderBy: 'id DESC',
    );
    return result.map((map) => Quote.fromMap(map)).toList();
  }

  // UPDATE - edit quote yang sudah ada
  Future<int> updateQuote(Quote quote) async {
    final db = await instance.database;
    return await db.update(
      'quotes',
      quote.toMap(),
      where: 'id = ?',
      whereArgs: [quote.id],
    );
  }

  // DELETE - hapus quote berdasarkan id
  Future<int> deleteQuote(int id) async {
    final db = await instance.database;
    return await db.delete(
      'quotes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Tutup koneksi database
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}