// src_Norte: CSV separado por punto y coma, UTF-8, fechas dd/mm/aaaa y género codificado
let
    Archivo = Bronze{[Name = "hris"]}[Content]{[Name = "gestoria_norte_empleados.csv"]}[Content],
    Csv = Csv.Document(Archivo, [Delimiter = ";", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Csv, [PromoteAllScalars = true]),
    ConFuente = Table.AddColumn(Encabezados, "Fuente", each "Gestoría Norte", type text)
in
    ConFuente
