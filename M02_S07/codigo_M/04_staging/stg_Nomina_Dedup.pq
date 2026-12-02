// stg_Nomina_Dedup: conserva la primera aparición de cada PayrollID (la regla DQ-N01 deja constancia)
let
    SinDuplicados = Table.Distinct(stg_Nomina, {"PayrollID"})
in
    SinDuplicados
