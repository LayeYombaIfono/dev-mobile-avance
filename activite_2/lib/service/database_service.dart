import 'package:activite_2/modele/endroit.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _db;
  static bool _initializing = false;

  static Future<void> _ensureLongitudeColumn(Database db) async {
    try {
      final pragma = await db.rawQuery("PRAGMA table_info('endroits')");
      final columns = pragma
          .map((row) => row['name']?.toString())
          .whereType<String>()
          .toList();

      if (!columns.contains('longitude')) {
        await db.execute('ALTER TABLE endroits ADD COLUMN longitude REAL');
        if (columns.contains('logitude')) {
          await db.execute('UPDATE endroits SET longitude = logitude');
        }
      }
    } catch (_) {
      // ignore - opération non critique
    }
  }

  // Initialiser / pré-ouvrir la DB (appel optionnel depuis main pour contrôler le loading)
  static Future<void> init() async {
    if (_db != null && _db!.isOpen) return;
    if (_initializing) return;
    _initializing = true;
    try {
      await _openDB();
    } finally {
      _initializing = false;
    }
  }

  static Future<Database> _openDB() async {
    if (_db != null && _db!.isOpen) return _db!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'endroits.db');

    _db = await openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE endroits(id TEXT PRIMARY KEY, nom TEXT, imagePath TEXT, latitude REAL, longitude REAL)',
        );
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _ensureLongitudeColumn(db);
        }
        if (oldVersion < 3) {
          await _ensureLongitudeColumn(db);
        }
      },
      onOpen: (db) async {
        await _ensureLongitudeColumn(db);
      },
    );

    return _db!;
  }

  static Future<void> insertEndroit(Endroit endroit) async {
    final db = await _openDB();
    await db.insert('endroits', endroit.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<Endroit>> getEndroits() async {
    final db = await _openDB();
    final maps = await db.query('endroits');
    return maps.map((map) => Endroit.fromMap(map)).toList();
  }

  // Utilitaire de développement : supprimer la DB pour forcer recréation propre
  // Ne pas appeler automatiquement au démarrage sauf si vous comprenez l'impact.
  static Future<void> resetDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'endroits.db');
    // fermer si ouvert
    try {
      if (_db != null && _db!.isOpen) {
        await _db!.close();
        _db = null;
      }
    } catch (_) {}
    await deleteDatabase(path);
  }
}

