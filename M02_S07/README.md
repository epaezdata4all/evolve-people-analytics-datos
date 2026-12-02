# M02 · Sesión 7 · Taller de Dataflows Gen2, Power Query y código M

Máster en People Analytics e IA · Evolve Academy · 14 de diciembre de 2026

## El caso
EVOLVE INDUSTRIES externaliza la gestión administrativa de su plantilla en **tres gestorías**. Cada una envía su extracción del HRIS con su propio formato. Además, la nómina llega en **un archivo por mes**. Hoy construiremos, sin escribir M desde cero, un **Dataflow Gen2** que perfila, estandariza y valida esos datos y publica en el Lakehouse de personas:

| Tabla de salida | Para qué sirve |
|---|---|
| `silver_empleados` | Maestro de empleados fiable, sin datos identificativos y con edad y antigüedad a la fecha de corte |
| `silver_nomina` | Nómina mensual validada, con el archivo de origen como linaje |
| `cuarentena_empleados` | Filas apartadas y el motivo (acceso restringido a RRHH) |
| `dq_incidencias` | Registro de cada incidencia de calidad detectada |
| `dq_scorecard` | Una fila por regla: filas evaluadas, filas KO, % de cumplimiento y semáforo |

## Contenido
```
bronze/                      ← datos de origen (los que subirás a Files/ de tu Lakehouse)
  _manifiesto.csv            (lista de archivos; la usa la ruta alternativa desde GitHub)
  hris/       gestoria_norte_empleados.csv  (; · UTF-8 · fechas dd/mm/aaaa · género codificado)
              gestoria_sur_empleados.csv    (, · cabeceras propias · fechas ISO)
              gestoria_centro_empleados.xlsx (títulos, filas en blanco y fila de totales)
  nomina/     nomina_2026_04.csv … nomina_2026_09.csv (; · decimales con coma)
  referencia/ map_departamentos.csv · catalogo_reglas_calidad.csv
codigo_M/
  01_parametros/  02_funciones/  03_fuentes/  04_staging/  05_calidad_y_salidas/  06_revision_IA/
plantilla_caza_de_incidencias.xlsx   ← entregable de la Práctica 1 (también en .csv)
prompts_copilot.md                   ← prompts sugeridos para Copilot
```

## Qué necesitas
- Acceso a Fabric con tu cuenta del curso y un área de trabajo en la capacidad del máster.
- **No necesitas licencia de Microsoft 365 ni Office**: todo el material está en este repositorio público.

## Antes de empezar (ruta recomendada · 5 minutos)
1. En la página principal del repositorio pulsa **Code > Download ZIP** y descomprímelo en tu equipo.
2. En Fabric, abre tu área de trabajo y tu Lakehouse (o crea uno: `lh_personas`).
3. En **Files**, usa **Cargar > Cargar carpeta** y sube la carpeta `M02_S07/bronze` completa.
4. Crea un **Dataflow Gen2** llamado `df_calidad_personas`.
5. Crea la consulta **Bronze**: Obtener datos → Lakehouse → tu Lakehouse → Files → bronze, y renómbrala como `Bronze`.

## Ruta alternativa: leer directamente desde GitHub
Si no puedes descargar o subir archivos, el dataflow puede leer los datos desde este repositorio:
1. Crea el parámetro `pRepoGitHub` con `codigo_M/03_fuentes/pRepoGitHub.pq`.
2. Crea una consulta en blanco, pega `codigo_M/03_fuentes/Bronze_GitHub.pq` y llámala `Bronze`.
3. Cuando Power Query pida la conexión a `https://raw.githubusercontent.com`, elige autenticación **Anónima**.

El resto del código es idéntico en las dos rutas. Si GitHub devuelve un error 429 (demasiadas peticiones), vuelve a la ruta recomendada.

Para conectar un único archivo sin código: Obtener datos → Texto/CSV → **Vínculo al archivo** y pega su URL «Raw», por ejemplo
`https://raw.githubusercontent.com/epaezdata4all/evolve-people-analytics-datos/main/M02_S07/bronze/hris/gestoria_norte_empleados.csv`

## Cómo usar el código
- Cada archivo `.pq` es **una consulta**. Crea una consulta en blanco (Ctrl+M), abre el editor avanzado (Ctrl+Shift+M), pega el contenido y renombra la consulta con el nombre del archivo.
- Para copiar un archivo desde GitHub, ábrelo y usa el botón **Copy raw file**.
- Los parámetros se crean en **Administrar parámetros** (o pegando el código como consulta en blanco).
- Las consultas intermedias (`Bronze`, `src_`, `ref_`, `stg_`, `dq_Incidencias_`) **no llevan destino**. Solo las cinco tablas de salida se publican en el Lakehouse.

## Plan B sin Fabric
Si un día no tienes capacidad disponible, puedes hacer las prácticas en Power BI Desktop o Excel:
- Con Internet: usa la ruta alternativa desde GitHub (funciona igual).
- Sin Internet: crea el parámetro `pRutaKit` con la ruta local de la carpeta `M02_S07` descomprimida y usa `03_fuentes/Bronze_PlanB_Desktop.pq` como consulta `Bronze`.

## Datos
Todos los datos son **sintéticos** y se generaron para este máster. Aun así, trátalos como si fueran reales: no los pegues en asistentes de IA externos.
