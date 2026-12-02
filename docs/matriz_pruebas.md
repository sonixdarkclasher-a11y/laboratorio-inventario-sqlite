# Matriz de pruebas funcionales — Inventario

**Asignatura:** Técnicas de Calidad de Software  
**Dispositivo:** Teléfono Android  
**Fecha de ejecución:** 02/12/2026

> Los resultados se registran según las comprobaciones que el estudiante confirmó haber realizado en su teléfono. Las evidencias fotográficas se encuentran en [docs/evidencias](evidencias/README.md).

| ID | Prueba | Resultado esperado | Resultado obtenido | Estado |
|---|---|---|---|---|
| P01 | Abrir la aplicación sin productos registrados | Mostrar mensaje de lista vacía | Se mostró «No hay productos registrados» | Aprobada |
| P02 | Registrar un producto de prueba (Teclado) | Guardar el producto | El estudiante confirmó que se guardó | Aprobada |
| P03 | Consultar el producto registrado | Mostrar el producto en el listado | El producto apareció en la lista | Aprobada |
| P04 | Registrar varios productos y comprobar el listado | Mostrar todos los productos registrados | Se registraron Cuaderno y Mouse y ambos aparecieron en el listado | Aprobada |
| P05 | Editar un producto de prueba | Guardar y mostrar los datos modificados | El estudiante confirmó que pudo editarlo | Aprobada |
| P06 | Eliminar un producto de prueba | Eliminarlo del listado | El estudiante confirmó que se eliminó | Aprobada |
| P07 | Cancelar una eliminación | El producto debe permanecer | Al cancelar, Cuaderno permaneció en el inventario | Aprobada |
| P08 | Enviar nombre vacío | Mostrar validación de nombre obligatorio | El estudiante confirmó que la validación impidió guardar el nombre vacío | Aprobada |
| P09 | Ingresar texto no numérico en precio | Mostrar validación de precio | El estudiante confirmó que el precio incorrecto fue rechazado | Aprobada |
| P10 | Ingresar precio negativo | Rechazar el valor | El estudiante confirmó que el precio incorrecto fue rechazado | Aprobada |
| P11 | Ingresar cantidad decimal o negativa | Rechazar el valor | El estudiante confirmó que la cantidad incorrecta fue rechazada | Aprobada |
| P12 | Guardar producto sin descripción | Permitir descripción opcional | Audífonos se guardó y apareció sin descripción | Aprobada |
| P13 | Cerrar completamente la aplicación | La aplicación se cierra | Se cerró para comprobar persistencia | Aprobada |
| P14 | Volver a abrir la aplicación | Recuperar los productos guardados | Cuaderno, Mouse y Audífonos aparecieron después de reabrir | Aprobada |
| P15 | Comparar datos antes y después de reabrir | Mantener los datos guardados | Se confirmó que los tres productos permanecieron | Aprobada |
| P16 | Eliminar todos los productos, cerrar y abrir | Mostrar nuevamente lista vacía | Se eliminaron los tres productos y, al reabrir, la lista permaneció vacía | Aprobada |

## Resumen actualizado

- Total de casos: 16
- Aprobadas: 16
- Fallidas: 0 reportadas
- Pendientes: 0

**Nota:** Las pruebas reflejan los resultados comunicados por el estudiante. Las capturas originales están publicadas en `docs/evidencias/`.
