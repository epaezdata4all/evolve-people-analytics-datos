// silver_empleados (DESTINO: Lakehouse): empleados sin incidencias bloqueantes,
// sin datos identificativos (minimización) y con edad y antigüedad a la fecha de corte
let
    Datos = stg_Empleados_Dedup,
    Incidencias = dq_incidencias,
    Bloqueados = List.Buffer(List.Distinct(Table.SelectRows(Incidencias, each [Tabla] = "empleados" and [Severidad] = "Alta")[EmployeeID])),
    Validos = Table.SelectRows(Datos, each not List.Contains(Bloqueados, [EmployeeID])),
    Avisos = Table.Group(
        Table.SelectRows(Incidencias, each [Tabla] = "empleados" and [Severidad] <> "Alta"),
        {"EmployeeID"}, {{"NumAvisosCalidad", each Table.RowCount(_), Int64.Type}}
    ),
    Cruce = Table.NestedJoin(Validos, {"EmployeeID"}, Avisos, {"EmployeeID"}, "A", JoinKind.LeftOuter),
    ConAvisos = Table.ExpandTableColumn(Cruce, "A", {"NumAvisosCalidad"}),
    SinNulos = Table.ReplaceValue(ConAvisos, null, 0, Replacer.ReplaceValue, {"NumAvisosCalidad"}),
    Edad = Table.AddColumn(SinNulos, "Edad", each
        if [FechaNacimiento] = null or [FechaNacimiento] = #date(1900, 1, 1) or [FechaNacimiento] > pFechaCorte then null
        else Number.RoundDown(Duration.Days(pFechaCorte - [FechaNacimiento]) / 365.25), Int64.Type),
    Antiguedad = Table.AddColumn(Edad, "AntiguedadAnios", each
        Number.Round(Duration.Days((if [FechaBaja] = null then pFechaCorte else [FechaBaja]) - [FechaAlta]) / 365.25, 1), type number),
    Minimizado = Table.RemoveColumns(Antiguedad, {"Nombre", "Apellidos", "FechaNacimiento"}),
    Tipado = Table.TransformColumnTypes(Minimizado, {{"NumAvisosCalidad", Int64.Type}})
in
    Tipado
