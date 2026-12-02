// dq_Incidencias_Empleados (PLANTILLA): cada regla es un registro con una función de prueba.
// Añadir una regla = añadir una línea a la lista Reglas (y su fila al catálogo CSV).
let
    Bruto = stg_Empleados,
    Datos = stg_Empleados_Dedup,
    IdsMaestro = List.Buffer(List.Distinct(List.RemoveNulls(Datos[EmployeeID]))),
    Conteo = Table.Group(Datos, {"EmployeeID"}, {{"Filas", each Table.RowCount(_), Int64.Type}}),
    IdsRepetidos = List.Buffer(Table.SelectRows(Conteo, each [Filas] > 1)[EmployeeID]),
    FormatoValido = (id as nullable text) as logical =>
        id <> null
        and Text.Length(id) = 9
        and Text.StartsWith(id, "EMP-")
        and Text.Length(Text.Select(Text.End(id, 5), {"0".."9"})) = 5,
    Reglas = {
        [ReglaID = "DQ-E02", Prueba = (r) => List.Contains(IdsRepetidos, r[EmployeeID])],
        [ReglaID = "DQ-E03", Prueba = (r) => r[DepartamentoOrigen] = null],
        // TODO · [ReglaID = "DQ-E04", Prueba = (r) => ...]   // Departamento informado en origen pero sin equivalencia en el catálogo
        [ReglaID = "DQ-E05", Prueba = (r) => r[FechaNacimiento] = null or r[FechaNacimiento] = #date(1900, 1, 1) or r[FechaNacimiento] > pFechaCorte],
        [ReglaID = "DQ-E06", Prueba = (r) => r[FechaAlta] = null],
        // TODO · [ReglaID = "DQ-E07", Prueba = (r) => ...]   // Fecha de baja anterior a la fecha de alta (ojo con los null)
        [ReglaID = "DQ-E08", Prueba = (r) => (r[EstadoEmpleado] = "Activo" and r[FechaBaja] <> null) or (r[EstadoEmpleado] = "Baja" and r[FechaBaja] = null)],
        // TODO · [ReglaID = "DQ-E09", Prueba = (r) => ...]   // ManagerID informado que no existe en IdsMaestro
        // TODO · [ReglaID = "DQ-E10", Prueba = (r) => ...]   // Género vacío o no reconocido tras la traducción
        [ReglaID = "DQ-E11", Prueba = (r) => not FormatoValido(r[EmployeeID])]
    },
    Evaluar = (regla as record) as table =>
        let
            Incumplen = Table.SelectRows(Datos, each regla[Prueba](_)),
            Claves = Table.SelectColumns(Incumplen, {"EmployeeID", "Fuente"})
        in
            Table.AddColumn(Claves, "ReglaID", each regla[ReglaID], type text),
    PorRegla = Table.Combine(List.Transform(Reglas, Evaluar)),
    Agrupado = Table.Group(Bruto, Table.ColumnNames(Bruto), {{"Copias", each Table.RowCount(_), Int64.Type}}),
    Duplicadas = Table.SelectRows(Agrupado, each [Copias] > 1),
    E01 = Table.AddColumn(Table.SelectColumns(Duplicadas, {"EmployeeID", "Fuente"}), "ReglaID", each "DQ-E01", type text),
    Resultado = Table.Combine({E01, PorRegla})
in
    Resultado
