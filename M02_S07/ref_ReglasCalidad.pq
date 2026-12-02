// ref_ReglasCalidad: catálogo de reglas de calidad (los metadatos son datos; la lógica vive en M)
let
    Archivo = Bronze{[Name = "referencia"]}[Content]{[Name = "catalogo_reglas_calidad.csv"]}[Content],
    Csv = Csv.Document(Archivo, [Delimiter = ";", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Csv, [PromoteAllScalars = true]),
    Tipado = Table.TransformColumnTypes(Encabezados, {{"ReglaID", type text}, {"Tabla", type text}, {"Dimension", type text}, {"Severidad", type text}, {"Descripcion", type text}, {"Accion", type text}})
in
    Tipado
