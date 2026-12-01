import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/screens/formulario_producto_screen.dart';

void main() {
  Widget crearAplicacion() => const MaterialApp(home: FormularioProductoScreen());
  Future<void> enviarFormulario(WidgetTester tester) async {
    await tester.ensureVisible(find.text('Guardar'));
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
  }

  group('Validaciones del formulario de producto', () {
    testWidgets('muestra error cuando el nombre está vacío', (tester) async {
      await tester.pumpWidget(crearAplicacion());
      await enviarFormulario(tester);
      expect(find.text('El nombre es obligatorio'), findsOneWidget);
    });
    testWidgets('rechaza un precio que no es numérico', (tester) async {
      await tester.pumpWidget(crearAplicacion());
      final campos=find.byType(TextFormField);
      await tester.enterText(campos.at(0),'Cuaderno');
      await tester.enterText(campos.at(2),'abc');
      await tester.enterText(campos.at(3),'2');
      await enviarFormulario(tester);
      expect(find.text('Ingrese un precio numérico'), findsOneWidget);
    });
    testWidgets('rechaza un precio negativo', (tester) async {
      await tester.pumpWidget(crearAplicacion());
      final campos=find.byType(TextFormField);
      await tester.enterText(campos.at(0),'Cuaderno');
      await tester.enterText(campos.at(2),'-5');
      await tester.enterText(campos.at(3),'2');
      await enviarFormulario(tester);
      expect(find.text('El precio no puede ser negativo'), findsOneWidget);
    });
    testWidgets('rechaza una cantidad decimal', (tester) async {
      await tester.pumpWidget(crearAplicacion());
      final campos=find.byType(TextFormField);
      await tester.enterText(campos.at(0),'Cuaderno');
      await tester.enterText(campos.at(2),'3.50');
      await tester.enterText(campos.at(3),'2.5');
      await enviarFormulario(tester);
      expect(find.text('Ingrese una cantidad entera válida'), findsOneWidget);
    });
    testWidgets('rechaza una cantidad negativa', (tester) async {
      await tester.pumpWidget(crearAplicacion());
      final campos=find.byType(TextFormField);
      await tester.enterText(campos.at(0),'Cuaderno');
      await tester.enterText(campos.at(2),'3.50');
      await tester.enterText(campos.at(3),'-1');
      await enviarFormulario(tester);
      expect(find.text('La cantidad no puede ser negativa'), findsOneWidget);
    });
    testWidgets('la descripción es opcional', (tester) async {
      await tester.pumpWidget(crearAplicacion());
      final campos=tester.widgetList<TextFormField>(find.byType(TextFormField)).toList();
      expect(campos[1].validator, isNull);
    });
  });
}
