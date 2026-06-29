import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static Database? _database;

  Future<Database> get db async {
    if (_database != null) return _database!;
    _database = await initDb();
    return _database!;
  }

  Future<Database> initDb() async {
    String path = join(await getDatabasesPath(), "e_tani.db");

    return await openDatabase(
      path,
      version: 2,
      onCreate: (database, version) async {
        await database.execute("""
        CREATE TABLE users(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          username TEXT UNIQUE,
          password TEXT
        )
        """);

        await database.execute("""
        CREATE TABLE tanaman(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nama TEXT,
          jenis TEXT,
          lokasi TEXT
        )
        """);
        await database.execute("""
        CREATE TABLE keuangan(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nominal TEXT,
          kategori TEXT
        )
        """);

        await database.execute("""
        CREATE TABLE artikel(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          judul TEXT,
          isi TEXT
        )
        """);
      },
    );
  }

  Future<int> register(String username, String password) async {
    final database = await db;

    return await database.insert("users", {
      "username": username,
      "password": password,
    }, conflictAlgorithm: ConflictAlgorithm.abort);
  }

  Future<bool> checkLogin(String username, String password) async {
    final database = await db;

    final result = await database.query(
      "users",
      where: "username=? AND password=?",
      whereArgs: [username, password],
    );

    return result.isNotEmpty;
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    final database = await db;
    return await database.query("users");
  }

  Future<int> updateUser(int id, String username, String password) async {
    final database = await db;

    return await database.update(
      "users",
      {"username": username, "password": password},
      where: "id=?",
      whereArgs: [id],
    );
  }

  Future<int> deleteUser(int id) async {
    final database = await db;

    return await database.delete("users", where: "id=?", whereArgs: [id]);
  }

  Future<int> insertTanaman(String nama, String jenis, String lokasi) async {
    final database = await db;

    return await database.insert("tanaman", {
      "nama": nama,
      "jenis": jenis,
      "lokasi": lokasi,
    });
  }

  Future<List<Map<String, dynamic>>> getTanaman() async {
    final database = await db;

    return await database.query("tanaman", orderBy: "id DESC");
  }

  Future<int> updateTanaman(
    int id,
    String nama,
    String jenis,
    String lokasi,
  ) async {
    final database = await db;

    return await database.update(
      "tanaman",
      {"nama": nama, "jenis": jenis, "lokasi": lokasi},
      where: "id=?",
      whereArgs: [id],
    );
  }

  Future<int> deleteTanaman(int id) async {
    final database = await db;

    return await database.delete("tanaman", where: "id=?", whereArgs: [id]);
  }


  Future<int> insertKeuangan(String nominal, String kategori) async {
    final database = await db;

    return await database.insert("keuangan", {
      "nominal": nominal,
      "kategori": kategori,
    });
  }

  Future<List<Map<String, dynamic>>> getKeuangan() async {
    final database = await db;

    return await database.query("keuangan", orderBy: "id DESC");
  }

  Future<int> updateKeuangan(int id, String nominal, String kategori) async {
    final database = await db;

    return await database.update(
      "keuangan",
      {"nominal": nominal, "kategori": kategori},
      where: "id=?",
      whereArgs: [id],
    );
  }

  Future<int> deleteKeuangan(int id) async {
    final database = await db;

    return await database.delete("keuangan", where: "id=?", whereArgs: [id]);
  }



  Future<int> insertArtikel(String judul, String isi) async {
    final database = await db;

    return await database.insert("artikel", {"judul": judul, "isi": isi});
  }

  Future<List<Map<String, dynamic>>> getArtikel() async {
    final database = await db;

    return await database.query("artikel", orderBy: "id DESC");
  }

  Future<int> updateArtikel(int id, String judul, String isi) async {
    final database = await db;

    return await database.update(
      "artikel",
      {"judul": judul, "isi": isi},
      where: "id=?",
      whereArgs: [id],
    );
  }

  Future<int> deleteArtikel(int id) async {
    final database = await db;

    return await database.delete("artikel", where: "id=?", whereArgs: [id]);
  }
}
