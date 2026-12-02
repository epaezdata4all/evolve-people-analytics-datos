// Práctica 0 · conexion_rapida_Norte: lee UN archivo del repositorio por su dirección «Raw».
// Antes hay que crear el parámetro pRepoGitHub. La primera vez, autenticación Anónima.
let
    Base = "https://raw.githubusercontent.com/",
    Ruta = pRepoGitHub & "/main/M02_S07/bronze/hris/",
    Origen = Web.Contents(Base, [RelativePath = Ruta & "gestoria_norte_empleados.csv"]),
    Csv = Csv.Document(Origen, [Delimiter = ";", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Tabla = Table.PromoteHeaders(Csv, [PromoteAllScalars = true])
in
    Tabla
