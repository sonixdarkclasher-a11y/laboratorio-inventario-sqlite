# Matriz de pruebas funcionales — Inventario

**Asignatura:** Técnicas de Calidad de Software  
**Dispositivo:** Teléfono Android  
**Fecha de ejecución:** 02/12/2026

> Los resultados aprobados corresponden a las pruebas que el estudiante confirmó haber ejecutado en su teléfono. Los casos restantes se mantienen pendientes hasta comprobarlos.

| ID | Prueba | Resultado esperado | Resultado obtenido | Estado |
|---|---|---|---|---|
| P01 | Abrir la aplicación sin productos registrados | Mostrar mensaje de lista vacía | Se mostró «No hay productos registrados» | Aprobada |
| P02 | Registrar un producto de prueba (Teclado) | Guardar el producto | El estudiante confirmó que se guardó | Aprobada |
| P03 | Consultar el producto registrado | Mostrar el producto en el listado | El producto apareció en la lista | Aprobada |
| P04 | Registrar varios productos y comprobar orden | Mostrar todos según el orden definido | Pendiente de comprobar | Pendiente |
| P05 | Editar un producto de prueba | Guardar y mostrar los datos modificados | El estudiante confirmó que pudo editarlo | Aprobada |
| P06 | Eliminar un producto de prueba | Eliminarlo del listado | El estudiante confirmó que se eliminó | Aprobada |
| P07 | Cancelar una eliminación | El producto debe permanecer | Pendiente de comprobar | Pendiente |
| P08 | Enviar nombre vacío | Mostrar validación de nombre obligatorio | El estudiante confirmó que la validación impidió guardar el nombre vacío | Aprobada |
| P09 | Ingresar texto no numérico en precio | Mostrar validación de precio | El estudiante confirmó que el precio incorrecto fue rechazado | Aprobada |
| P10 | Ingresar precio negativo | Rechazar el valor | El estudiante confirmó que el precio incorrecto fue rechazado | Aprobada |
| P11 | Ingresar cantidad decimal o negativa | Rechazar el valor | El estudiante confirmó que la cantidad incorrecta fue rechazada | Aprobada |
| P12 | Guardar producto sin descripción | Permitir descripción opcional | Pendiente de comprobar | Pendiente |
| P13 | Cerrar completamente la aplicación | La aplicación se cierra | Se cerró para comprobar persistencia | Aprobada |
| P14 | Volver a abrir la aplicación | Recuperar los productos guardados | El producto seguía apareciendo | Aprobada |
| P15 | Comparar datos antes y después de reabrir | Mantener los datos guardados | Se confirmó que el producto permanecía | Aprobada |
| P16 | Eliminar todos los productos, cerrar y abrir | Mostrar nuevamente lista vacía | Pendiente de comprobar | Pendiente |

## Resumen actualizado

- Total de casos: 16
- Aprobadas: 11
- Fallidas: 0 reportadas
- Pendientes: 5

**Nota:** Adjuntar las capturas reales correspondientes en `docs/evidencias/`. No se deben marcar como ejecutadas las pruebas que todavía no se han realizado.
