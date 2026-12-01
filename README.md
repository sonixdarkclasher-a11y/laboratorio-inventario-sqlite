# E5_A1 — Aplicación móvil Inventario con SQLite

Aplicación móvil desarrollada con Flutter y Dart para registrar, consultar, actualizar y eliminar productos mediante SQLite local.

**Asignatura:** Técnicas de Calidad de Software  
**Estudiante:** Jonathan Josué Guzmán Alarcón

## Funciones
- Registro, consulta, edición y eliminación de productos.
- Validación de nombre, precio y cantidad.
- Descripción opcional.
- Persistencia local con SQLite.

## Preparación
Con Flutter instalado, ejecutar en la raíz:

```bash
flutter create --org edu.curso --project-name inventario_sqlite --platforms android,ios .
flutter pub get
flutter analyze
flutter test
flutter run
```

La matriz P01–P16 y las evidencias E1–E8 se deben completar después de probar la aplicación realmente en Android. Consulta `docs/estado_entrega.md`; no se presentan pruebas ni capturas como realizadas si aún están pendientes.
