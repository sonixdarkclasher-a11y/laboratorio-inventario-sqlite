# Guía para repasar el funcionamiento

- **main.dart:** inicia Flutter y muestra la pantalla principal.
- **Producto:** representa un registro y convierte datos con toMap() y fromMap().
- **DatabaseHelper:** administra la conexión SQLite y las operaciones CRUD.
- **ListaProductosScreen:** consulta y muestra los productos.
- **FormularioProductoScreen:** registra o edita, validando los campos.
- **ProductoCard:** presenta cada producto y sus acciones.

## SQLite
La base local se llama inventario.db y contiene la tabla productos. SQLite guarda la información en el dispositivo sin necesitar un servidor externo.

## CRUD
- Create: insertarProducto() agrega un registro.
- Read: obtenerProductos() consulta los registros.
- Update: actualizarProducto() modifica por ID.
- Delete: eliminarProducto() elimina por ID.

## Conversión de datos
toMap() convierte Producto en un mapa para SQLite. fromMap() reconstruye el objeto desde una fila de la base de datos.

## Consultas parametrizadas
where: 'id = ?' y whereArgs evitan concatenar directamente el ID en las consultas de actualización y eliminación.

## Validaciones
Nombre obligatorio; precio numérico y no negativo; cantidad entera y no negativa. La descripción es opcional. La tabla también contiene restricciones CHECK para precio y cantidad.

## Preguntas para defender
**¿Qué es Singleton?** Mantiene una sola instancia reutilizable de DatabaseHelper.  
**¿Cuándo se crea la tabla?** En onCreate, cuando se abre por primera vez la base de datos.  
**¿Cómo se comprueba persistencia?** Se guardan productos, se cierra completamente la app y se abre de nuevo para comprobar que siguen ahí.

La ejecución de flutter analyze, flutter test y las pruebas manuales debe comprobarse en el entorno Flutter/Android antes de reportarla como realizada.
