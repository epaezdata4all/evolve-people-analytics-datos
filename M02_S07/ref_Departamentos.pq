// ref_Departamentos: catálogo de equivalencias de departamento (sin destino)
let
    Archivo = Bronze{[Name = "referencia"]}[Content]{[Name = "map_departamentos.csv"]}[Content],
    Csv = Csv.Document(Archivo, [Delimiter = ";", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Csv, [PromoteAllScalars = true]),
    ConClave = Table.AddColumn(Encabezados, "ClaveDepartamento", each Text.Lower(fnLimpiarTexto([ValorOrigen])), type nullable text),
    Resultado = Table.SelectColumns(ConClave, {"ClaveDepartamento", "DepartamentoCanonico"})
in
    Resultado
