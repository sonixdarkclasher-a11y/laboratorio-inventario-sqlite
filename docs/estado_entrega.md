# Estado de la entrega

## Implementado en el proyecto

- Modelo Producto y conversiones toMap/fromMap.
- Administrador SQLite y tabla productos.
- Operaciones CRUD y consultas parametrizadas.
- Pantallas de listado y formulario de alta/edición.
- Validaciones de nombre, precio y cantidad.
- Widget reutilizable de tarjeta.
- Pruebas automatizadas y documentación técnica.
- Proyecto publicado en GitHub y compilación Android mediante GitHub Actions.

## Comprobado manualmente en teléfono Android

- La aplicación se instala y abre.
- Se muestra el mensaje de lista vacía al inicio.
- Se registra un producto de prueba.
- El producto aparece en el listado.
- Se edita un producto y el estudiante confirma el guardado del cambio.
- Se elimina un producto.
- El producto registrado permanece después de cerrar completamente y volver a abrir la aplicación.

Consultar los resultados individuales en [matriz_pruebas.md](matriz_pruebas.md).

## Pendiente antes de la entrega final

- Ejecutar las pruebas de validación de entradas vacías, precio no numérico/negativo y cantidad decimal/negativa.
- Comprobar cancelación del diálogo de eliminación y descripción opcional.
- Completar los casos P04 y P16.
- Incorporar las capturas auténticas E1–E8 en `docs/evidencias/`.
- Revisar que todas las evidencias estén visibles en el repositorio.

No se deben inventar capturas ni marcar como ejecutadas pruebas que no se hayan realizado.
