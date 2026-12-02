# M02 · Sesión 7 · Taller de Dataflows Gen2, Power Query y código M

Máster en People Analytics e IA · Evolve Academy · Lunes 14 de diciembre de 2026 · 3 horas (con 15 minutos de descanso)

Material de esta sesión del Módulo 2 (Big Data en RRHH con Microsoft Fabric). Todos los datos son **ficticios**.

## El caso
EVOLVE INDUSTRIES trabaja con **tres gestorías** (Norte, Sur y Centro). Cada una envía su listado de empleados con un formato distinto, y la nómina llega en **un archivo por mes**. Antes de analizar nada, hay que responder a una pregunta: **¿podemos fiarnos de estos datos?**

En la sesión se construye un **Dataflow Gen2** que revisa, limpia y valida esos datos y deja cinco tablas en el Lakehouse:

| Tabla final | Para qué sirve |
|---|---|
| `silver_empleados` | Listado de empleados fiable, sin nombres ni apellidos, con edad y antigüedad |
| `silver_nomina` | Nómina mensual revisada |
| `cuarentena_empleados` | Empleados apartados para revisar y el motivo |
| `dq_incidencias` | Cada problema de calidad encontrado |
| `dq_scorecard` | Resumen por regla de calidad: cuántas filas cumplen y cuántas no |

## Práctica 0 · Conectar con el repositorio (10 minutos)
No hace falta descargar ni subir nada: el dataflow lee los archivos directamente de este repositorio.

1. En el área de trabajo de Fabric, crear un **Lakehouse** vacío llamado `lh_personas` (lo usará la Práctica 3 para guardar las cinco tablas finales) y un **Dataflow Gen2** llamado `df_calidad_personas`.
2. **Probar sin código:** Obtener datos › **Texto/CSV** › Vínculo al archivo, pegar esta dirección y elegir autenticación **Anónima**:
   `https://raw.githubusercontent.com/epaezdata4all/evolve-people-analytics-datos/main/M02_S07/bronze/hris/gestoria_norte_empleados.csv`
   Si aparecen los empleados de la Gestoría Norte, la conexión funciona (esta consulta de prueba se puede borrar después).
3. **Crear el parámetro:** consulta en blanco, abrir el editor avanzado, pegar `codigo_M/03_fuentes/pRepoGitHub.pq` y llamarla `pRepoGitHub`.
   (También vale Administrar parámetros › Nuevo: tipo Texto, valor `epaezdata4all/evolve-people-analytics-datos`.)
4. **Crear la consulta Bronze:** consulta en blanco llamada exactamente `Bronze`, con el código de `codigo_M/03_fuentes/Bronze_GitHub.pq`.
   Debe mostrar tres filas: `hris`, `nomina` y `referencia`.
5. Opcional: `codigo_M/03_fuentes/conexion_rapida_Norte.pq` muestra cómo leer un solo archivo con el parámetro.

Los nombres `pRepoGitHub` y `Bronze` deben escribirse exactamente así: el resto de consultas los usan.
Si al guardar aparece un error de tipos o de almacenamiento provisional, desmarcar **Habilitar almacenamiento provisional** en `Bronze` y en las consultas intermedias (solo las cinco tablas finales van al Lakehouse).

No hace falta licencia de Microsoft 365 ni de Office: basta un navegador y el acceso a Fabric.

## Opcional: trabajar desde el Lakehouse
Para guardar los archivos originales en Fabric (capa Bronze), descargar el repositorio (**Code › Download ZIP**) y, en **Files** del Lakehouse `lh_personas` creado en la Práctica 0, usar **⋯ › Cargar › Cargar carpeta** con la carpeta `M02_S07/bronze`. Después, la consulta `Bronze` se crea con **Obtener datos › Lakehouse** navegando a `Files/bronze`.

## Contenido de la carpeta
```
bronze/                datos tal como llegan (los lee la consulta Bronze)
  hris/                listados de empleados de las tres gestorías
  nomina/              un archivo de nómina por mes (abril a septiembre de 2026)
  referencia/          catálogo de departamentos y catálogo de reglas de calidad
  _manifiesto.csv      lista de archivos (la usa la consulta Bronze_GitHub)
codigo_M/              una consulta por archivo, en el orden en que se usan
  01_parametros/       valores que se cambian en un solo sitio (fecha de corte…)
  02_funciones/        limpiezas reutilizables
  03_fuentes/          conexión al repositorio (Práctica 0) y a cada gestoría
  04_staging/          unión y estandarización (plantillas de la Práctica 2)
  05_calidad_y_salidas/ reglas de calidad y tablas finales (plantilla de la Práctica 3)
  06_revision_IA/      consulta generada por IA para revisar y checklist ¿CUADRA?
plantilla_caza_de_incidencias.xlsx / .csv   entregable de la Práctica 1
prompts_copilot.md     ejemplos de peticiones a Copilot
```

## Cómo usar el código
- Cada archivo `.pq` es **una consulta**. Para copiarla: abrir el archivo en GitHub y pulsar **Copy raw file** (icono de copiar).
- En el dataflow: **Ctrl+M** crea una consulta en blanco, **Ctrl+Shift+M** abre el editor avanzado; pegar el código y poner a la consulta el mismo nombre que el archivo.
- Solo las cinco tablas finales se guardan en el Lakehouse. Las demás consultas son pasos intermedios.

## Sin acceso a Fabric
Las prácticas también funcionan en Power BI Desktop o en Excel (Datos › Obtener datos): con Internet, seguir la Práctica 0 igual; sin Internet, crear el parámetro `pRutaKit` con la ruta local de la carpeta `M02_S07` y usar `Bronze_PlanB_Desktop.pq` como consulta `Bronze`.

## Glosario rápido
| Término | Qué significa aquí |
|---|---|
| Repositorio (GitHub) | Carpeta pública en Internet con los archivos de la sesión y su historial de cambios |
| Archivo «Raw» | La versión del archivo sin la página de GitHub alrededor; es la que lee Power Query |
| CSV | Archivo de texto con una fila por registro y las columnas separadas por `;` o `,` |
| Fabric | Plataforma de datos de Microsoft donde se guardan, transforman y analizan los datos |
| Lakehouse | Almacén de datos de Fabric: **Files** guarda archivos tal cual; **Tables** guarda tablas listas para consultar |
| Bronze / Silver | Capas de la arquitectura medallón: Bronze, el dato tal como llega; Silver, el dato limpio y validado |
| Power Query | Herramienta para conectar, limpiar y combinar datos paso a paso, sin programar |
| Dataflow Gen2 | Power Query dentro de Fabric, que guarda el resultado en el Lakehouse |
| Consulta / paso | Una consulta es una tabla que se prepara; cada transformación es un paso que queda registrado |
| Código M | El lenguaje que Power Query escribe por detrás con cada paso |
| Parámetro | Un valor con nombre (por ejemplo, la fecha de corte) que se cambia en un solo sitio |
| Perfilado | Medir los datos antes de tocarlos: vacíos, errores, valores distintos y repetidos |
| Regla de calidad | Una comprobación que se repite en cada actualización (por ejemplo, «fecha de baja anterior a la de alta») |
| Cuarentena | Tabla donde se apartan las filas que no superan una regla grave, para revisarlas sin perderlas |

## Datos
Todos los datos son **sintéticos**: se han generado para la docencia, contienen errores introducidos a propósito y no corresponden a personas reales. Aun así, conviene tratarlos como si lo fueran y no pegarlos en asistentes de IA externos.
