// stg_Empleados_Dedup: elimina filas idénticas (la regla DQ-E01 deja constancia)
let
    SinDuplicados = Table.Distinct(stg_Empleados)
in
    SinDuplicados
