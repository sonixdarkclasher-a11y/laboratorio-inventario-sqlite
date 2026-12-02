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
- Se registran y consultan varios productos.
- Se edita un producto y se confirma el guardado del cambio.
- Se cancela una eliminación y el producto permanece.
- Se guarda un producto sin descripción.
- Los productos permanecen después de cerrar completamente y volver a abrir la aplicación.
- Se eliminan todos los productos y la lista continúa vacía después de cerrar y volver a abrir.

Consultar los resultados individuales en [matriz_pruebas.md](matriz_pruebas.md).

## Evidencias

- Nueve capturas originales publicadas en [docs/evidencias/](evidencias/).
- Se conservaron los nombres originales de los archivos.

## Revisión técnica pendiente de confirmación

- Revisar el resultado de la ejecución más reciente de GitHub Actions después de la carga de evidencias.
- Confirmar que el flujo final termine correctamente con análisis, pruebas automatizadas y compilación APK.

No se deben declarar exitosos los chequeos automáticos hasta que la ejecución correspondiente haya finalizado.
