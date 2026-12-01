import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/models/producto.dart';

void main() {
  group('Modelo Producto', () {
    test('convierte los datos a mapa y omite el ID en un alta nueva', () {
      const producto = Producto(id: 7, nombre: ' Cuaderno ', descripcion: 'Rayado', precio: 3.5, cantidad: 25);
      final mapa = producto.toMap(incluirId: false);
      expect(mapa.containsKey('id'), isFalse);
      expect(mapa['nombre'], 'Cuaderno');
      expect(mapa['precio'], 3.5);
    });
    test('reconstruye un producto desde un mapa SQLite', () {
      final producto = Producto.fromMap({'id': 2, 'nombre': 'Lápiz', 'descripcion': '', 'precio': 0.5, 'cantidad': 100});
      expect(producto.id, 2);
      expect(producto.nombre, 'Lápiz');
      expect(producto.precio, 0.5);
    });
    test('copyWith conserva los campos no modificados', () {
      const original = Producto(id: 1, nombre: 'Regla', precio: 1.2, cantidad: 15);
      final editado = original.copyWith(cantidad: 20);
      expect(editado.nombre, 'Regla');
      expect(editado.cantidad, 20);
      expect(editado.id, 1);
    });
  });
}
