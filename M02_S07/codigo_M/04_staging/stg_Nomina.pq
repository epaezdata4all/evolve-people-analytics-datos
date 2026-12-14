// stg_Nomina (PLANTILLA): combina los archivos mensuales de la carpeta nomina por nombre de columna.
// Agosto trae una columna extra y otro orden: Table.Combine lo resuelve por nombre.
let
    Carpeta = Bronze{[Name = "nomina"]}[Content],
    Archivos = Table.SelectRows(Carpeta, each Text.StartsWith([Name], "nomina_") and Text.EndsWith([Name], ".csv")),
    Ordenados = Table.Sort(Archivos, {{"Name", Order.Ascending}}),
    Leidos = Table.AddColumn(Ordenados, "Datos", (fila) =>
        let
            Csv = Csv.Document(fila[Content], [Delimiter = ";", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
            Encabezados = Table.PromoteHeaders(Csv, [PromoteAllScalars = true])
        in
            Table.AddColumn(Encabezados, "Archivo", each fila[Name], type text)
    ),
    Combinados = Table.Combine(Leidos[Datos]),
    SinObservaciones = Table.RemoveColumns(Combinados, {"Observaciones"}, MissingField.Ignore),
    Tipados = Table.TransformColumnTypes(SinObservaciones, {
        {"Año", Int64.Type}, {"Mes", Int64.Type},
        {"SalarioBase", type number}, {"Complementos", type number}, {"Bonus", type number},
        {"Variable", type number}, {"HorasExtra", type number}, {"DevengoTotal", type number},
        {"RetencionIRPF", type number}, {"SeguridadSocial", type number}, {"Neto", type number}
    }, "ES-es"),   // TODO · ¿Qué configuración regional necesitan importes como 3801,36?
    Claves = Table.TransformColumns(Tipados, {
        {"EmployeeID", each Text.Upper(fnLimpiarTexto(_)), type nullable text},
        {"PayrollID", fnLimpiarTexto, type nullable text}
    })
in
    Claves
