import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'persona.dart';
import 'cita.dart';

class DB {
  static Future<Database> _conectarDB() async {
    return openDatabase(
      join(await getDatabasesPath(), "citas_app.db"), // Cambiado nombre para evitar conflictos
      version: 1,
      onConfigure: (db) => db.execute("PRAGMA foreign_keys = ON"),
      onCreate: (db, version) async {
        await db.execute(
          "CREATE TABLE PERSONA("
              "IDPERSONA INTEGER PRIMARY KEY AUTOINCREMENT,"
              " NOMBRE TEXT,"
              " TELEFONO TEXT)",
        );
        await db.execute(
          "CREATE TABLE CITA("
              "IDCITA INTEGER PRIMARY KEY AUTOINCREMENT,"
              " LUGAR TEXT,"
              " FECHA TEXT,"
              " HORA TEXT,"
              " ANOTACIONES TEXT,"
              " IDPERSONA INTEGER,"
              " FOREIGN KEY (IDPERSONA) REFERENCES PERSONA(IDPERSONA) ON DELETE CASCADE)",
        );
      },
    );
  }

  // --- CRUD PERSONA ---
  static Future<int> insertarPersona(Persona p) async {
    Database db = await _conectarDB();
    return db.insert("PERSONA", p.toJSON()..remove("IDPERSONA"));
  }

  static Future<List<Persona>> obtenerPersonas() async {
    Database db = await _conectarDB();
    final List<Map<String, dynamic>> personasMap = await db.query('PERSONA');
    return List.generate(personasMap.length, (i) => Persona.fromMap(personasMap[i]));
  }

  static Future<int> actualizarPersona(Persona p) async {
    Database db = await _conectarDB();
    return db.update("PERSONA", p.toJSON(), where: 'IDPERSONA = ?', whereArgs: [p.IDPERSONA]);
  }

  static Future<int> eliminarPersona(int id) async {
    Database db = await _conectarDB();
    return db.delete("PERSONA", where: 'IDPERSONA = ?', whereArgs: [id]);
  }

  // --- CRUD CITA ---
  static Future<int> insertarCita(Cita c) async {
    Database db = await _conectarDB();
    return db.insert("CITA", c.toJSON()..remove("IDCITA"));
  }

  static Future<List<Cita>> obtenerCitas() async {
    Database db = await _conectarDB();
    final List<Map<String, dynamic>> citasMap = await db.query('CITA');
    return List.generate(citasMap.length, (i) => Cita.fromMap(citasMap[i]));
  }

  static Future<int> actualizarCita(Cita c) async {
    Database db = await _conectarDB();
    return db.update("CITA", c.toJSON(), where: 'IDCITA = ?', whereArgs: [c.IDCITA]);
  }

  static Future<int> eliminarCita(int id) async {
    Database db = await _conectarDB();
    return db.delete("CITA", where: 'IDCITA = ?', whereArgs: [id]);
  }

  // --- VISTA "HOY" ---
  static Future<List<Cita>> obtenerCitasHoyAdelante() async {
    Database db = await _conectarDB();
    // Obtiene la fecha actual en formato 'YYYY-MM-DD'
    String hoy = DateTime.now().toIso8601String().split('T').first;

    final List<Map<String, dynamic>> citasMap = await db.query(
      'CITA',
      where: 'FECHA >= ?',
      whereArgs: [hoy],
      orderBy: 'FECHA ASC, HORA ASC', // Ordena por fecha y luego por hora
    );
    return List.generate(citasMap.length, (i) => Cita.fromMap(citasMap[i]));
  }
}