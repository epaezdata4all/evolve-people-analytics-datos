# Checklist ¿CUADRA? para revisar código M generado por IA

Antes de aceptar una consulta (propia, de otra persona o de Copilot), conviene preguntarse si **cuadra**:

| Letra | Pregunta | Cómo comprobarlo en Power Query |
|---|---|---|
| **C** · Conteos | ¿Cuántas filas entran y cuántas salen en cada paso? ¿Se puede explicar cada diferencia? | Seleccionar paso a paso y mirar el recuento de la barra de estado; usar Table.RowCount en una consulta auxiliar. |
| **U** · Unicidad y uniones | ¿La clave es única? ¿El tipo de combinación conserva lo que debe conservar? | Perfil de columna (distintos frente a únicos); revisar JoinKind en cada Table.NestedJoin. |
| **A** · Asunciones de tipo y región | ¿Fechas, decimales y codificación se interpretan con la configuración regional correcta? | Revisar el tercer argumento de Table.TransformColumnTypes y el Encoding de Csv.Document. |
| **D** · Descartes silenciosos | ¿Algún paso elimina filas sin dejar rastro (quitar errores, Distinct, filtros, join interno)? | Buscar Table.RemoveRowsWithErrors, Table.Distinct, Table.SelectRows y JoinKind.Inner. |
| **R** · Reproducibilidad | ¿El resultado será el mismo mañana? ¿Hay rutas, fechas u opciones fijas en el código? | Buscar DateTime.LocalNow, rutas escritas a mano y valores que deberían ser parámetros. |
| **A** · Auditoría | ¿Queda registro de lo que se corrigió o se apartó, y de por qué? | Comprobar que existe una tabla de incidencias o de cuarentena con el motivo. |

Regla de oro: **si no se sabe explicar el paso, no se publica.**
