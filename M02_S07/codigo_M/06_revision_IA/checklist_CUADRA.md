# Checklist ¿CUADRA? para revisar código M generado por IA

Antes de aceptar una consulta (tuya, de un compañero o de Copilot), pregúntate si **cuadra**:

| Letra | Pregunta | Cómo comprobarlo en Power Query |
|---|---|---|
| **C** · Conteos | ¿Cuántas filas entran y cuántas salen en cada paso? ¿Sé explicar cada diferencia? | Selecciona paso a paso y mira el recuento de la barra de estado; usa Table.RowCount en una consulta auxiliar. |
| **U** · Unicidad y uniones | ¿La clave es única? ¿El tipo de combinación conserva lo que debe conservar? | Perfil de columna (distintos frente a únicos); revisa JoinKind en cada Table.NestedJoin. |
| **A** · Asunciones de tipo y región | ¿Fechas, decimales y codificación se interpretan con la configuración regional correcta? | Revisa el tercer argumento de Table.TransformColumnTypes y el Encoding de Csv.Document. |
| **D** · Descartes silenciosos | ¿Algún paso elimina filas sin dejar rastro (quitar errores, Distinct, filtros, join interno)? | Busca Table.RemoveRowsWithErrors, Table.Distinct, Table.SelectRows y JoinKind.Inner. |
| **R** · Reproducibilidad | ¿El resultado será el mismo mañana? ¿Hay rutas, fechas u opciones fijas en el código? | Busca DateTime.LocalNow, rutas escritas a mano y valores que deberían ser parámetros. |
| **A** · Auditoría | ¿Queda registro de lo que se corrigió o se apartó, y de por qué? | Comprueba que existe una tabla de incidencias o de cuarentena con el motivo. |

Regla de oro: **si no sabes explicar el paso, no lo publiques.**
