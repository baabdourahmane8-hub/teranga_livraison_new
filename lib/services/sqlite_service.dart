import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/commande_model.dart';

class SQLiteService {
  static final SQLiteService _instance = SQLiteService._internal();
  factory SQLiteService() => _instance;
  SQLiteService._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'teranga.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE commandes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            client_id TEXT,
            livreur_id TEXT,
            type_commande TEXT,
            depart TEXT,
            destination TEXT,
            description TEXT,
            mode_livraison TEXT,
            statut TEXT,
            date_creation TEXT
          )
        ''');
      },
    );
  }

  Future<int> addCommande(CommandeModel commande) async {
    final db = await database;
    return await db.insert('commandes', commande.toMap());
  }

  Future<List<CommandeModel>> getCommandes(String clientId) async {
    final db = await database;
    final maps = await db.query(
      'commandes',
      where: 'client_id = ?',
      whereArgs: [clientId],
      orderBy: 'id DESC',
    );

    return List.generate(maps.length, (i) => CommandeModel.fromMap(maps[i]));
  }
}
