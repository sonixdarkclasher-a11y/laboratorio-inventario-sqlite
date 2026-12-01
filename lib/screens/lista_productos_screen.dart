import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/producto.dart';
import '../widgets/producto_card.dart';
import 'formulario_producto_screen.dart';

class ListaProductosScreen extends StatefulWidget {
  const ListaProductosScreen({super.key});
  @override
  State<ListaProductosScreen> createState() => _ListaProductosScreenState();
}

class _ListaProductosScreenState extends State<ListaProductosScreen> {
  List<Producto> _productos = [];
  bool _cargando = true;
  String? _error;

  @override
  void initState() { super.initState(); _cargarProductos(); }

  Future<void> _cargarProductos() async {
    setState(() { _cargando = true; _error = null; });
    try {
      final datos = await DatabaseHelper.instance.obtenerProductos();
      if (!mounted) return;
      setState(() { _productos = datos; _cargando = false; });
    } catch (e) {
      if (!mounted) return;
      setState(() { _error = e.toString(); _cargando = false; });
    }
  }

  Future<void> _abrirFormulario({Producto? producto}) async {
    final resultado = await Navigator.push<bool>(context, MaterialPageRoute(
      builder: (_) => FormularioProductoScreen(producto: producto)));
    if (!mounted) return;
    if (resultado == true) {
      await _cargarProductos();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(producto == null ? 'Producto guardado' : 'Producto actualizado')));
    }
  }

  Future<void> _confirmarEliminar(Producto producto) async {
    final confirmar = await showDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(
      title: const Text('Eliminar producto'),
      content: Text('¿Está seguro de eliminar "${producto.nombre}"? Esta acción no se puede deshacer.'),
      actions: [TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Eliminar'))],
    ));
    if (confirmar != true || !mounted) return;
    try {
      await DatabaseHelper.instance.eliminarProducto(producto.id!);
      if (!mounted) return;
      await _cargarProductos();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Producto eliminado')));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('No se pudo completar la operación. ${e.toString().replaceFirst('Exception: ', '')}')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Inventario'), actions: [IconButton(tooltip: 'Actualizar lista', onPressed: _cargarProductos, icon: const Icon(Icons.refresh))]),
    body: _cargando ? const Center(child: CircularProgressIndicator())
      : _error != null ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red), const SizedBox(height: 12), Text('Ocurrió un problema al consultar los productos.\n$_error', textAlign: TextAlign.center),
          const SizedBox(height: 12), OutlinedButton(onPressed: _cargarProductos, child: const Text('Reintentar'))])) )
      : _productos.isEmpty ? Center(child: Padding(padding: const EdgeInsets.all(30), child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.inventory_2_outlined, size: 76, color: Theme.of(context).colorScheme.primary), const SizedBox(height: 16),
          Text('No hay productos registrados', style: Theme.of(context).textTheme.titleLarge), const SizedBox(height: 8),
          const Text('Presione el botón + para agregar el primer producto.', textAlign: TextAlign.center)])))
      : RefreshIndicator(onRefresh: _cargarProductos, child: ListView.builder(padding: const EdgeInsets.only(top: 8, bottom: 90), itemCount: _productos.length,
          itemBuilder: (_, i) => ProductoCard(producto: _productos[i], onEditar: () => _abrirFormulario(producto: _productos[i]), onEliminar: () => _confirmarEliminar(_productos[i])))),
    floatingActionButton: FloatingActionButton.extended(onPressed: () => _abrirFormulario(), icon: const Icon(Icons.add), label: const Text('Agregar')),
  );
}
