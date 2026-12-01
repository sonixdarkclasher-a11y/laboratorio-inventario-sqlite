import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/producto.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();
  static const String _nombreBd = 'inventario.db';
  static const String _tabla = 'productos';
  Future<Database>? _databaseFuture;

  Future<Database> get database async {
    final future = _databaseFuture ??= _inicializarBaseDatos();
    try { return await future; } catch (_) { _databaseFuture = null; rethrow; }
  }

  Future<Database> _inicializarBaseDatos() async {
    final ruta = join(await getDatabasesPath(), _nombreBd);
    return openDatabase(ruta, version: 1, onCreate: (db, version) async {
      await db.execute('''CREATE TABLE $_tabla (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        precio REAL NOT NULL CHECK (precio >= 0),
        cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
      )''');
    });
  }

  Future<int> insertarProducto(Producto producto) async {
    try { final db = await database; return await db.insert(_tabla, producto.toMap(incluirId: false), conflictAlgorithm: ConflictAlgorithm.abort); }
    catch (e) { throw Exception('No fue posible guardar el producto: $e'); }
  }

  Future<List<Producto>> obtenerProductos() async {
    try { final db = await database; final filas = await db.query(_tabla, orderBy: 'nombre COLLATE NOCASE ASC'); return filas.map(Producto.fromMap).toList(); }
    catch (e) { throw Exception('No fue posible consultar los productos: $e'); }
  }

  Future<int> actualizarProducto(Producto producto) async {
    if (producto.id == null) throw ArgumentError('El producto debe tener ID para actualizarse.');
    try { final db = await database; return await db.update(_tabla, producto.toMap(incluirId: false), where: 'id = ?', whereArgs: [producto.id]); }
    catch (e) { throw Exception('No fue posible actualizar el producto: $e'); }
  }

  Future<int> eliminarProducto(int id) async {
    try { final db = await database; return await db.delete(_tabla, where: 'id = ?', whereArgs: [id]); }
    catch (e) { throw Exception('No fue posible eliminar el producto: $e'); }
  }
}
