// Bronze directo desde GitHub (ruta alternativa: sin subir nada al Lakehouse).
// Lee el manifiesto del repositorio y reproduce las carpetas hris, nomina y referencia,
// así que el resto de consultas del kit funciona sin cambios.
// Pega este código en una consulta en blanco y llámala Bronze.
// La primera vez, en la conexión a https://raw.githubusercontent.com elige autenticación Anónima.
let
    UrlBase = "https://raw.githubusercontent.com/",
    RutaBronze = pRepoGitHub & "/main/M02_S07/bronze/",
    LeerArchivo = (rutaRelativa as text) as binary =>
        Web.Contents(UrlBase, [RelativePath = RutaBronze & rutaRelativa]),
    Manifiesto = Table.PromoteHeaders(
        Csv.Document(LeerArchivo("_manifiesto.csv"), [Delimiter = ";", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
        [PromoteAllScalars = true]),
    ConContenido = Table.AddColumn(Manifiesto, "Content", each LeerArchivo([Carpeta] & "/" & [Archivo]), type binary),
    Archivos = Table.RenameColumns(ConContenido, {{"Archivo", "Name"}}),
    PorCarpeta = Table.Group(Archivos, {"Carpeta"}, {{"Content", each Table.SelectColumns(_, {"Name", "Content"}), type table}}),
    Bronze = Table.RenameColumns(PorCarpeta, {{"Carpeta", "Name"}})
in
    Bronze
