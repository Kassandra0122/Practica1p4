import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Basededatoshelper {
  static final Basededatoshelper _instance = Basededatoshelper._internal();
  factory Basededatoshelper() => _instance;

  Basededatoshelper._internal();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'Usuarios.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE usuarios(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          usuario TEXT NOT NULL,
          password TEXT NOT NULL
        )
      ''');
      },
    );
  }

  Future<int> insertar(String usuario, String password) async {
    final db = await database;
    return await db.insert('usuarios', {
      'usuario': usuario,
      'password': password,
    });
  }

  Future<List<Map<String, dynamic>>> obtenerUsuarios() async {
    final db = await database;
    return await db.query('usuarios');
  }

  Future eliminar(int id) async {
    final db = await database;
    return await db.delete('usuarios', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> modificar(int nid, String nusuario, String npassword) async {
    final db = await database;
    return await db.update(
      'usuarios',
      {'usuario': nusuario, 'password': npassword},
      where: 'id = ?',
      whereArgs: [nid],
    );
  }
}
