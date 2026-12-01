class Producto {
  const Producto({this.id, required this.nombre, this.descripcion = '', required this.precio, required this.cantidad});
  final int? id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int cantidad;

  Map<String, Object?> toMap({bool incluirId = true}) {
    final mapa = <String, Object?>{'nombre': nombre.trim(), 'descripcion': descripcion.trim(), 'precio': precio, 'cantidad': cantidad};
    if (incluirId && id != null) mapa['id'] = id;
    return mapa;
  }

  factory Producto.fromMap(Map<String, Object?> map) => Producto(
    id: map['id'] as int?, nombre: map['nombre'] as String,
    descripcion: (map['descripcion'] as String?) ?? '',
    precio: (map['precio'] as num).toDouble(), cantidad: map['cantidad'] as int,
  );

  Producto copyWith({int? id, String? nombre, String? descripcion, double? precio, int? cantidad}) => Producto(
    id: id ?? this.id, nombre: nombre ?? this.nombre, descripcion: descripcion ?? this.descripcion,
    precio: precio ?? this.precio, cantidad: cantidad ?? this.cantidad,
  );
}
