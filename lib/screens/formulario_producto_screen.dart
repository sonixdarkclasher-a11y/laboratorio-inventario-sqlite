import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/producto.dart';

class FormularioProductoScreen extends StatefulWidget {
  const FormularioProductoScreen({super.key, this.producto});
  final Producto? producto;
  @override
  State<FormularioProductoScreen> createState() => _FormularioProductoScreenState();
}

class _FormularioProductoScreenState extends State<FormularioProductoScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombre;
  late final TextEditingController _descripcion;
  late final TextEditingController _precio;
  late final TextEditingController _cantidad;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    final p = widget.producto;
    _nombre = TextEditingController(text: p?.nombre ?? '');
    _descripcion = TextEditingController(text: p?.descripcion ?? '');
    _precio = TextEditingController(text: p?.precio.toString() ?? '');
    _cantidad = TextEditingController(text: p?.cantidad.toString() ?? '');
  }

  @override
  void dispose() {
    _nombre.dispose(); _descripcion.dispose(); _precio.dispose(); _cantidad.dispose();
    super.dispose();
  }

  String? _validarPrecio(String? valor) {
    final numero = double.tryParse((valor ?? '').trim().replaceAll(',', '.'));
    if (numero == null || !numero.isFinite) return 'Ingrese un precio numérico';
    if (numero < 0) return 'El precio no puede ser negativo';
    return null;
  }

  String? _validarCantidad(String? valor) {
    final numero = int.tryParse((valor ?? '').trim());
    if (numero == null) return 'Ingrese una cantidad entera válida';
    if (numero < 0) return 'La cantidad no puede ser negativa';
    return null;
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _guardando = true);
    final producto = Producto(
      id: widget.producto?.id,
      nombre: _nombre.text.trim(),
      descripcion: _descripcion.text.trim(),
      precio: double.parse(_precio.text.trim().replaceAll(',', '.')),
      cantidad: int.parse(_cantidad.text.trim()),
    );
    try {
      if (widget.producto == null) {
        await DatabaseHelper.instance.insertarProducto(producto);
      } else {
        await DatabaseHelper.instance.actualizarProducto(producto);
      }
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('No se pudo guardar el producto. ${e.toString().replaceFirst('Exception: ', '')}')));
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final editar = widget.producto != null;
    return Scaffold(
      appBar: AppBar(title: Text(editar ? 'Editar producto' : 'Nuevo producto')),
      body: Form(key: _formKey, child: ListView(padding: const EdgeInsets.all(20), children: [
        TextFormField(controller: _nombre, textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(labelText: 'Nombre *', prefixIcon: Icon(Icons.label_outline), border: OutlineInputBorder()),
          validator: (v) => (v == null || v.trim().isEmpty) ? 'El nombre es obligatorio' : null),
        const SizedBox(height: 14),
        TextFormField(controller: _descripcion, maxLines: 3, decoration: const InputDecoration(labelText: 'Descripción', prefixIcon: Icon(Icons.notes), border: OutlineInputBorder())),
        const SizedBox(height: 14),
        TextFormField(controller: _precio, keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          decoration: const InputDecoration(labelText: 'Precio *', prefixIcon: Icon(Icons.attach_money), border: OutlineInputBorder()), validator: _validarPrecio),
        const SizedBox(height: 14),
        TextFormField(controller: _cantidad, keyboardType: const TextInputType.numberWithOptions(signed: true),
          decoration: const InputDecoration(labelText: 'Cantidad *', prefixIcon: Icon(Icons.inventory_2_outlined), border: OutlineInputBorder()), validator: _validarCantidad),
        const SizedBox(height: 24),
        FilledButton.icon(onPressed: _guardando ? null : _guardar,
          icon: _guardando ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.save_outlined),
          label: Text(_guardando ? 'Guardando...' : (editar ? 'Actualizar' : 'Guardar'))),
      ])),
    );
  }
}
