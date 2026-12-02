// Ayuda para src_Sur: pega este paso después de "Encabezados promovidos"
// y sustituye #"Encabezados promovidos" por el nombre real de tu paso anterior.
Renombradas = Table.RenameColumns(#"Encabezados promovidos", {
    {"ID_EMPLEADO", "EmployeeID"}, {"NOMBRE", "Nombre"}, {"APELLIDOS", "Apellidos"},
    {"SEXO", "Género"}, {"F_NACIMIENTO", "FechaNacimiento"}, {"PROVINCIA", "Provincia"},
    {"CENTRO", "CentroTrabajo"}, {"DPTO", "Departamento"}, {"AREA", "Área"},
    {"PUESTO", "Puesto"}, {"ID_RESPONSABLE", "ManagerID"}, {"F_ALTA", "FechaAlta"},
    {"F_BAJA", "FechaBaja"}, {"ESTADO", "EstadoEmpleado"}, {"CONTRATO", "TipoContrato"},
    {"JORNADA", "Jornada"}, {"NIVEL", "NivelProfesional"}, {"MODALIDAD", "ModalidadTrabajo"}
})
