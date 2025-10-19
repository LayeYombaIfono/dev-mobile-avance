import 'package:gestion_endroit_favoris/models/endroit.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class EndroitsInfoDB {
  static Database? _database;

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'endroits.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          ''' CREATE TABLE endroits (id TEXT PRIMARY KEY, nom TEXT, imagePath TEXT) ''',
        );
      },
    );
  }

  static Future<Database> get database async {
    _database??= await _initDB();
    return _database!;
  }

  static Future<void> insertEndroit(Endroit endroit) async {
    final db = await database;
    await db.insert('endroits', {
      'id': endroit.id,
      'nom': endroit.nom,
      'imagePath': endroit.imagePath
    });
  }

  static Future<List<Endroit>> getEndroit()async{
    final db = await database;
    final data = await db.query('endroits');
    return data.map((e)=> Endroit(
      id: e['id']as String,
      nom: e['nom'] as String,
      imagePath: e['imagePath']as String?,

    )).toList();
  }

  static Future<void> deleteEndroit(String id) async {
    final db = await database;
    await db.delete('endroits', where: 'id = ?', whereArgs: [id]);
  }

}
