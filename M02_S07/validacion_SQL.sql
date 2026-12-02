-- Validación en el punto de conexión SQL del Lakehouse (solo lectura)
-- 1. Filas por tabla de salida
SELECT 'silver_empleados' AS tabla, COUNT(*) AS filas FROM silver_empleados
UNION ALL SELECT 'cuarentena_empleados', COUNT(*) FROM cuarentena_empleados
UNION ALL SELECT 'silver_nomina', COUNT(*) FROM silver_nomina
UNION ALL SELECT 'dq_incidencias', COUNT(*) FROM dq_incidencias;

-- 2. Incidencias por dimensión y severidad
SELECT Tabla, Dimension, Severidad, COUNT(*) AS incidencias
FROM dq_incidencias
GROUP BY Tabla, Dimension, Severidad
ORDER BY Tabla, incidencias DESC;

-- 3. Scorecard: reglas que no llegan al 100 %
SELECT ReglaID, Descripcion, FilasEvaluadas, FilasKO, PctCumplimiento, Semaforo
FROM dq_scorecard
WHERE FilasKO > 0
ORDER BY Semaforo, FilasKO DESC;

-- 4. Pregunta de negocio con datos ya fiables: plantilla activa por departamento y centro
SELECT Departamento, CentroTrabajo, COUNT(*) AS plantilla_activa
FROM silver_empleados
WHERE EstadoEmpleado = 'Activo'
GROUP BY Departamento, CentroTrabajo
ORDER BY Departamento, CentroTrabajo;
