# E5_A1 — Aplicación móvil Inventario con SQLite

Aplicación móvil desarrollada con Flutter y Dart para administrar productos mediante una base de datos local SQLite.

**Estudiante:** Jonathan Josué Guzmán Alarcón  
**Asignatura:** Técnicas de Calidad de Software  
**Tecnologías:** Flutter 3.44.8, Dart, SQLite, sqflite y path  
**Plataforma de prueba:** Android

## Objetivo

Desarrollar una aplicación móvil que permita registrar, consultar, actualizar y eliminar productos, validar los datos ingresados y conservar la información localmente después de cerrar y volver a abrir la aplicación.

## Funcionalidades

- Registro de productos con nombre, descripción, precio y cantidad.
- Consulta de productos y estado de lista vacía.
- Actualización de productos existentes.
- Eliminación de productos.
- Validación de los campos del formulario.
- Persistencia de datos mediante SQLite.

## Estructura principal

```
lib/
├── main.dart
├── models/producto.dart
├── database/database_helper.dart
├── screens/
│   ├── lista_productos_screen.dart
│   └── formulario_producto_screen.dart
└── widgets/producto_card.dart

docs/
├── matriz_pruebas.md
├── estado_entrega.md
├── lista_verificacion.md
└── evidencias/
```

## Requisitos

- Flutter 3.44.8 o compatible.
- Dart incluido con Flutter.
- Android Studio o Visual Studio Code.
- Dispositivo Android o emulador.

## Instalación y ejecución

Desde la raíz del proyecto:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

La base de datos SQLite se crea y administra desde el código de la aplicación. No es necesario subir el archivo físico de la base de datos generado durante la ejecución.

## Operaciones CRUD

| Operación | Descripción |
|---|---|
| Crear | Registrar un producto nuevo. |
| Leer | Consultar y visualizar los productos guardados. |
| Actualizar | Modificar los datos de un producto. |
| Eliminar | Quitar un producto de la base local. |

## Pruebas y evidencias

- [Matriz de pruebas P01–P16](docs/matriz_pruebas.md)
- [Estado de la entrega](docs/estado_entrega.md)
- [Evidencias solicitadas](docs/evidencias/README.md)

Se han comprobado manualmente en un teléfono Android el registro, la consulta, la edición, la eliminación y la persistencia después de cerrar y volver a abrir la aplicación. La matriz distingue esas comprobaciones de los casos todavía pendientes. Las capturas auténticas deben incorporarse en `docs/evidencias/` antes de la entrega final.

## Conclusión

El proyecto permite practicar la integración de Flutter con SQLite, la separación de responsabilidades, las operaciones CRUD y la comprobación del almacenamiento local. La entrega final debe incluir los resultados reales de las pruebas y sus evidencias correspondientes.
