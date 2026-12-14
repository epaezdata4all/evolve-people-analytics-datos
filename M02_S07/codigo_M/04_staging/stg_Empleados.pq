// stg_Empleados (PLANTILLA): une las tres gestorías y estandariza textos, códigos, fechas y departamento.
// Completa los tres bloques marcados con TODO. Puedes pedir ayuda a Copilot, pero revisa lo que proponga.
let
    Combinadas = Table.Combine({src_Norte, src_Sur, src_Centro}),
    MapaGenero = [
        H = "Hombre", HOMBRE = "Hombre", M = "Mujer", MUJER = "Mujer",
        NB = "No binario", #"NO BINARIO" = "No binario",
        ND = "Prefiere no indicar", #"PREFIERE NO INDICAR" = "Prefiere no indicar"
    ],
    Textos = Table.TransformColumns(Combinadas, {
        {"EmployeeID", each Text.Upper(fnLimpiarTexto(_)), type nullable text},
        {"Nombre", fnLimpiarTexto, type nullable text},
        {"Apellidos", fnLimpiarTexto, type nullable text},
        {"Provincia", each Text.Proper(fnLimpiarTexto(_)), type nullable text},
        {"CentroTrabajo", fnLimpiarTexto, type nullable text},
        {"Área", fnLimpiarTexto, type nullable text},
        {"Puesto", fnLimpiarTexto, type nullable text},
        {"ManagerID", each Text.Upper(fnLimpiarTexto(_)), type nullable text},
        {"EstadoEmpleado", fnLimpiarTexto, type nullable text},
        {"TipoContrato", fnLimpiarTexto, type nullable text},
        {"Jornada", fnLimpiarTexto, type nullable text},
        {"NivelProfesional", each Text.Proper(fnLimpiarTexto(_)), type nullable text},
        {"ModalidadTrabajo", fnLimpiarTexto, type nullable text}
    }),
    // TODO 1 · Género: traduce los códigos de cada gestoría con MapaGenero.
    // Pista: Record.FieldOrDefault(MapaGenero, Text.Upper(valor), null). Cuidado con los vacíos.
    Genero = Textos,
    // TODO 2 · Fechas: aplica fnFechaFlexible a FechaNacimiento, FechaAlta y FechaBaja (tipo nullable date).
    Fechas = Genero,
    DeptoLimpio = Table.TransformColumns(Fechas, {{"Departamento", fnLimpiarTexto, type nullable text}}),
    DeptoOrigen = Table.RenameColumns(DeptoLimpio, {{"Departamento", "DepartamentoOrigen"}}),
    ConClave = Table.AddColumn(DeptoOrigen, "ClaveDepartamento", each if [DepartamentoOrigen] = null then null else Text.Lower([DepartamentoOrigen]), type nullable text),
    // TODO 3 · Departamento: ¿qué tipo de combinación conserva TODAS las filas aunque no estén en el catálogo?
    Cruce = Table.NestedJoin(ConClave, {"ClaveDepartamento"}, ref_Departamentos, {"ClaveDepartamento"}, "Mapa", JoinKind.LeftOuter),
    Expandida = Table.ExpandTableColumn(Cruce, "Mapa", {"DepartamentoCanonico"}, {"Departamento"}),
    Columnas = Table.SelectColumns(Expandida, {
        "EmployeeID", "Nombre", "Apellidos", "Género", "FechaNacimiento", "Provincia", "CentroTrabajo",
        "DepartamentoOrigen", "Departamento", "Área", "Puesto", "ManagerID", "FechaAlta", "FechaBaja",
        "EstadoEmpleado", "TipoContrato", "Jornada", "NivelProfesional", "ModalidadTrabajo", "Fuente"
    }),
    Tipado = Table.TransformColumnTypes(Columnas, {{"Departamento", type text}})
in
    Tipado
