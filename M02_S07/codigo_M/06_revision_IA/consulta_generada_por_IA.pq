// Petición hecha a un asistente de IA:
// "Une las tres gestorías, limpia el departamento, calcula la edad
//  y déjame solo empleados válidos para el Lakehouse."
// La consulta "funciona": no da ningún error. ¿Le darías el visto bueno?
// Revísala con la checklist ¿CUADRA? y anota cada problema que encuentres.
let
    Norte = Table.PromoteHeaders(
        Csv.Document(Bronze{[Name = "hris"]}[Content]{[Name = "gestoria_norte_empleados.csv"]}[Content],
            [Delimiter = ";", Encoding = 1252])),
    Sur = Table.RenameColumns(
        Table.PromoteHeaders(Csv.Document(Bronze{[Name = "hris"]}[Content]{[Name = "gestoria_sur_empleados.csv"]}[Content],
            [Delimiter = ",", Encoding = 65001])),
        {{"ID_EMPLEADO", "EmployeeID"}, {"DPTO", "Departamento"}, {"F_NACIMIENTO", "FechaNacimiento"},
         {"F_ALTA", "FechaAlta"}, {"ESTADO", "EstadoEmpleado"}}),
    Combinado = Table.Combine({Norte, Sur}),
    Tipos = Table.TransformColumnTypes(Combinado,
        {{"FechaNacimiento", type date}, {"FechaAlta", type date}}, "en-US"),
    SinErrores = Table.RemoveRowsWithErrors(Tipos, {"FechaNacimiento", "FechaAlta"}),
    SinDuplicados = Table.Distinct(SinErrores, {"EmployeeID"}),
    Cruce = Table.NestedJoin(SinDuplicados, {"Departamento"}, ref_Departamentos, {"ClaveDepartamento"}, "Mapa", JoinKind.Inner),
    Expandido = Table.ExpandTableColumn(Cruce, "Mapa", {"DepartamentoCanonico"}),
    Activos = Table.SelectRows(Expandido, each [EstadoEmpleado] = "Activo"),
    Edad = Table.AddColumn(Activos, "Edad",
        each Number.RoundDown(Duration.Days(Date.From(DateTime.LocalNow()) - [FechaNacimiento]) / 365), Int64.Type)
in
    Edad
