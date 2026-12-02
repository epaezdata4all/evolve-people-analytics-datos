// src_Sur: CSV separado por comas con nombres de columna propios de la gestoría
let
    Archivo = Bronze{[Name = "hris"]}[Content]{[Name = "gestoria_sur_empleados.csv"]}[Content],
    Csv = Csv.Document(Archivo, [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Csv, [PromoteAllScalars = true]),
    Renombradas = Table.RenameColumns(Encabezados, {
        {"ID_EMPLEADO", "EmployeeID"}, {"NOMBRE", "Nombre"}, {"APELLIDOS", "Apellidos"},
        {"SEXO", "Género"}, {"F_NACIMIENTO", "FechaNacimiento"}, {"PROVINCIA", "Provincia"},
        {"CENTRO", "CentroTrabajo"}, {"DPTO", "Departamento"}, {"AREA", "Área"},
        {"PUESTO", "Puesto"}, {"ID_RESPONSABLE", "ManagerID"}, {"F_ALTA", "FechaAlta"},
        {"F_BAJA", "FechaBaja"}, {"ESTADO", "EstadoEmpleado"}, {"CONTRATO", "TipoContrato"},
        {"JORNADA", "Jornada"}, {"NIVEL", "NivelProfesional"}, {"MODALIDAD", "ModalidadTrabajo"}
    }),
    ConFuente = Table.AddColumn(Renombradas, "Fuente", each "Gestoría Sur", type text)
in
    ConFuente
