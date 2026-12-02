// dq_Incidencias_Nomina: mismas ideas aplicadas a la nómina mensual
let
    Bruto = stg_Nomina,
    Datos = stg_Nomina_Dedup,
    IdsMaestro = List.Buffer(List.Distinct(List.RemoveNulls(stg_Empleados_Dedup[EmployeeID]))),
    Medianas = Table.Group(Datos, {"EmployeeID"}, {{"MedianaDevengo", each List.Median([DevengoTotal]), type number}}),
    Cruce = Table.NestedJoin(Datos, {"EmployeeID"}, Medianas, {"EmployeeID"}, "M", JoinKind.LeftOuter),
    ConMediana = Table.ExpandTableColumn(Cruce, "M", {"MedianaDevengo"}),
    Reglas = {
        [ReglaID = "DQ-N02", Prueba = (r) => not List.Contains(IdsMaestro, r[EmployeeID])],
        [ReglaID = "DQ-N03", Prueba = (r) => r[SalarioBase] = null or r[SalarioBase] <= 0],
        [ReglaID = "DQ-N04", Prueba = (r) => Number.Abs(r[DevengoTotal] - List.Sum({r[SalarioBase], r[Complementos], r[Bonus], r[Variable], r[HorasExtra]})) > 0.01],
        [ReglaID = "DQ-N05", Prueba = (r) => r[MedianaDevengo] <> null and r[DevengoTotal] > pUmbralOutlier * r[MedianaDevengo]]
    },
    Evaluar = (regla as record) as table =>
        let
            Incumplen = Table.SelectRows(ConMediana, each regla[Prueba](_)),
            Claves = Table.SelectColumns(Incumplen, {"PayrollID", "EmployeeID", "Archivo"})
        in
            Table.AddColumn(Claves, "ReglaID", each regla[ReglaID], type text),
    PorRegla = Table.Combine(List.Transform(Reglas, Evaluar)),
    Repetidos = Table.SelectRows(
        Table.Group(Bruto, {"PayrollID"}, {
            {"Copias", each Table.RowCount(_), Int64.Type},
            {"EmployeeID", each List.First([EmployeeID]), type nullable text},
            {"Archivo", each List.Last([Archivo]), type text}
        }),
        each [Copias] > 1
    ),
    N01 = Table.AddColumn(Table.SelectColumns(Repetidos, {"PayrollID", "EmployeeID", "Archivo"}), "ReglaID", each "DQ-N01", type text),
    Resultado = Table.Combine({N01, PorRegla})
in
    Resultado
