// src_Centro: Excel con tres filas de título, filas en blanco y una fila final de totales
let
    Archivo = Bronze{[Name = "hris"]}[Content]{[Name = "gestoria_centro_empleados.xlsx"]}[Content],
    Libro = Excel.Workbook(Archivo, null, true),
    Hoja = Libro{[Item = "Empleados", Kind = "Sheet"]}[Data],
    SinTitulo = Table.Skip(Hoja, 3),
    Encabezados = Table.PromoteHeaders(SinTitulo, [PromoteAllScalars = true]),
    SinFilasVacias = Table.SelectRows(
        Encabezados,
        each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null}))
    ),
    SinTotales = Table.SelectRows(SinFilasVacias, each [EmployeeID] = null or not Text.StartsWith(Text.From([EmployeeID]), "TOTAL")),
    ConFuente = Table.AddColumn(SinTotales, "Fuente", each "Gestoría Centro", type text)
in
    ConFuente
