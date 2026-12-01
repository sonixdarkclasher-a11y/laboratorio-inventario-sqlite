import 'package:flutter/material.dart';
import '../models/producto.dart';

class ProductoCard extends StatelessWidget {
  const ProductoCard({super.key, required this.producto, required this.onEditar, required this.onEliminar});
  final Producto producto;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final descripcion = producto.descripcion.trim().isEmpty ? 'Sin descripción' : producto.descripcion;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Expanded(child: Text(producto.nombre, style: tema.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
          IconButton(tooltip: 'Editar', onPressed: onEditar, icon: const Icon(Icons.edit_outlined)),
          IconButton(tooltip: 'Eliminar', onPressed: onEliminar, icon: const Icon(Icons.delete_outline, color: Colors.red))]),
        Text(descripcion), const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 4, children: [
          Chip(avatar: const Icon(Icons.attach_money, size: 17), label: Text(producto.precio.toStringAsFixed(2))),
          Chip(avatar: const Icon(Icons.inventory_2_outlined, size: 17), label: Text('Cantidad: ${producto.cantidad}')),
        ]),
      ])),
    );
  }
}
