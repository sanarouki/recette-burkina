
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _database;
  static const String tableLikes = 'likes';

  static final DatabaseService instance = DatabaseService._init();
  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('recettes.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableLikes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nom_recette TEXT NOT NULL UNIQUE,
        likes_supplementaires INTEGER NOT NULL DEFAULT 0,
        user_liked INTEGER NOT NULL DEFAULT 0,
        date_modification TEXT NOT NULL
      )
    ''');
  }

  // Liker une recette
  Future<void> likeRecette(String nomRecette) async {
    final db = await database;
    
    final result = await db.query(
      tableLikes,
      where: 'nom_recette = ?',
      whereArgs: [nomRecette],
    );

    if (result.isEmpty) {
      await db.insert(tableLikes, {
        'nom_recette': nomRecette,
        'likes_supplementaires': 1,
        'user_liked': 1,
        'date_modification': DateTime.now().toIso8601String(),
      });
    } else {
      final currentLikes = result.first['likes_supplementaires'] as int;
      await db.update(
        tableLikes,
        {
          'likes_supplementaires': currentLikes + 1,
          'user_liked': 1,
          'date_modification': DateTime.now().toIso8601String(),
        },
        where: 'nom_recette = ?',
        whereArgs: [nomRecette],
      );
    }
  }

  // Retirer le like
  Future<void> unlikeRecette(String nomRecette) async {
    final db = await database;
    
    final result = await db.query(
      tableLikes,
      where: 'nom_recette = ?',
      whereArgs: [nomRecette],
    );

    if (result.isNotEmpty) {
      final currentLikes = result.first['likes_supplementaires'] as int;
      final newLikes = currentLikes > 0 ? currentLikes - 1 : 0;
      
      await db.update(
        tableLikes,
        {
          'likes_supplementaires': newLikes,
          'user_liked': 0,
          'date_modification': DateTime.now().toIso8601String(),
        },
        where: 'nom_recette = ?',
        whereArgs: [nomRecette],
      );
    }
  }

  // Vérifier si l'utilisateur a liké
  Future<bool> hasUserLiked(String nomRecette) async {
    final db = await database;
    
    final result = await db.query(
      tableLikes,
      where: 'nom_recette = ?',
      whereArgs: [nomRecette],
    );
    
    if (result.isEmpty) return false;
    return (result.first['user_liked'] as int) == 1;
  }

  // Obtenir les likes supplémentaires
  Future<int> getLikesSupplementaires(String nomRecette) async {
    final db = await database;
    
    final result = await db.query(
      tableLikes,
      where: 'nom_recette = ?',
      whereArgs: [nomRecette],
    );
    
    if (result.isEmpty) return 0;
    return result.first['likes_supplementaires'] as int;
  }

  // NOUVEAU : Obtenir le total (base + supplémentaires)
  Future<int> getTotalLikes(String nomRecette, int likesDeBase) async {
    final supplementaires = await getLikesSupplementaires(nomRecette);
    return likesDeBase + supplementaires;
  }

  // Obtenir toutes les recettes likées par l'utilisateur
  Future<List<String>> getUserLikedRecettes() async {
    final db = await database;
    
    final result = await db.query(
      tableLikes,
      where: 'user_liked = ?',
      whereArgs: [1],
      orderBy: 'date_modification DESC',
    );
    
    return result.map((map) => map['nom_recette'] as String).toList();
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}