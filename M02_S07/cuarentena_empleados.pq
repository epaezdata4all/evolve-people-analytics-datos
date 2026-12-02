// cuarentena_empleados (DESTINO: Lakehouse, acceso restringido a RRHH): filas apartadas y por qué
let
    Bloqueantes = Table.SelectRows(dq_incidencias, each [Tabla] = "empleados" and [Severidad] = "Alta"),
    Motivos = Table.Group(Bloqueantes, {"EmployeeID"}, {{"Motivos", each Text.Combine(List.Sort(List.Distinct([ReglaID])), ", "), type text}}),
    Cruce = Table.NestedJoin(stg_Empleados_Dedup, {"EmployeeID"}, Motivos, {"EmployeeID"}, "M", JoinKind.Inner),
    Resultado = Table.ExpandTableColumn(Cruce, "M", {"Motivos"})
in
    Resultado
