// silver_nomina (DESTINO: Lakehouse): nómina sin incidencias bloqueantes, con el archivo de origen como linaje
let
    Bloqueadas = List.Buffer(List.Distinct(Table.SelectRows(dq_incidencias, each [Tabla] = "nomina" and [Severidad] = "Alta")[Clave])),
    Validas = Table.SelectRows(stg_Nomina_Dedup, each not List.Contains(Bloqueadas, [PayrollID])),
    Resultado = Table.RenameColumns(Validas, {{"Archivo", "ArchivoOrigen"}})
in
    Resultado
