// dq_incidencias (DESTINO: Lakehouse): registro único de incidencias con sus metadatos
let
    Empleados = Table.DuplicateColumn(dq_Incidencias_Empleados, "EmployeeID", "Clave", type nullable text),
    Nomina = Table.RenameColumns(dq_Incidencias_Nomina, {{"PayrollID", "Clave"}, {"Archivo", "Fuente"}}),
    Todas = Table.Combine({Empleados, Nomina}),
    Cruce = Table.NestedJoin(Todas, {"ReglaID"}, ref_ReglasCalidad, {"ReglaID"}, "Catalogo", JoinKind.LeftOuter),
    Expandida = Table.ExpandTableColumn(Cruce, "Catalogo", {"Tabla", "Dimension", "Severidad", "Descripcion"}),
    ConFecha = Table.AddColumn(Expandida, "FechaCorte", each pFechaCorte, type date),
    Columnas = Table.SelectColumns(ConFecha, {"Tabla", "ReglaID", "Dimension", "Severidad", "Descripcion", "Clave", "EmployeeID", "Fuente", "FechaCorte"}),
    Tipado = Table.TransformColumnTypes(Columnas, {
        {"Tabla", type text}, {"ReglaID", type text}, {"Dimension", type text}, {"Severidad", type text},
        {"Descripcion", type text}, {"Clave", type text}, {"EmployeeID", type text}, {"Fuente", type text}
    })
in
    Tipado
