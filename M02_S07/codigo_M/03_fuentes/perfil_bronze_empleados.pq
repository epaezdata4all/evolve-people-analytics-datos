// perfil_bronze_empleados: perfil de columnas de las tres fuentes unidas, antes de limpiar.
// Todo se convierte a texto para comparar fuentes heterogéneas sin errores de tipo.
let
    Combinado = Table.Combine({src_Norte, src_Sur, src_Centro}),
    TodoTexto = Table.TransformColumns(
        Combinado,
        List.Transform(
            Table.ColumnNames(Combinado),
            (columna) => {columna, each if _ = null or _ = "" then null else Text.From(_), type nullable text}
        )
    ),
    Perfil = Table.Profile(TodoTexto),
    Seleccion = Table.SelectColumns(Perfil, {"Column", "Min", "Max", "Count", "NullCount", "DistinctCount"}),
    Tipado = Table.TransformColumnTypes(Seleccion, {{"Column", type text}, {"Min", type text}, {"Max", type text}, {"Count", Int64.Type}, {"NullCount", Int64.Type}, {"DistinctCount", Int64.Type}}),
    PctNulos = Table.AddColumn(Tipado, "PctNulos", each if [Count] = 0 then null else [NullCount] / [Count], type number)
in
    PctNulos
