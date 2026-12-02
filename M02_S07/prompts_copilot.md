# Prompts sugeridos para Copilot en Dataflow Gen2

Copilot propone; tú revisas. Después de cada respuesta: mira los **pasos aplicados**, la **barra de fórmulas** y el **recuento de filas**. Aplica la checklist ¿CUADRA?

## Práctica 1 · Perfilar
1. `Explica qué hace cada paso de la consulta src_Norte y qué tipo de dato tiene cada columna.`
2. `¿Qué columnas de src_Sur tienen valores vacíos y cuántos hay en cada una?`
3. `Muéstrame los valores distintos de la columna Departamento en src_Norte con su número de filas.`

## Práctica 2 · Estandarizar
4. `En stg_Empleados, ¿cuántas filas hay por Fuente? Devuélvelo como tabla.`
5. `Explica por qué la configuración regional es-ES es necesaria en stg_Nomina.`
6. `¿Esta consulta se pliega (query folding) en algún paso? ¿Por qué sí o por qué no?`

## Práctica 3 · Reglas de calidad
7. `En dq_Incidencias_Empleados añade a la lista Reglas una regla DQ-E07 que marque las filas cuya FechaBaja es anterior a FechaAlta. Ten en cuenta que ambas pueden ser null. Sigue el mismo formato que las reglas existentes.`
8. `Añade la regla DQ-E09: ManagerID informado que no existe en la lista IdsMaestro. Mismo formato que las demás.`
9. `Explica la regla DQ-E05 en lenguaje de negocio para alguien de RRHH.`
10. `¿Cuántas incidencias hay por ReglaID en dq_incidencias?`

## Revisión del código generado por IA
11. `Revisa esta consulta y dime qué pasos pueden eliminar filas sin avisar.`
12. `¿Qué ocurre con una fecha 03/04/2024 si se convierte con la configuración regional en-US?`

> Recuerda: Copilot en Fabric necesita una capacidad de pago (F2 o superior) y que el administrador lo tenga habilitado. Si no está disponible, usa el chat de IA que prefieras con datos de ejemplo, nunca con datos reales de personas.
