// dq_scorecard (DESTINO: Lakehouse): una fila por regla con su grado de cumplimiento
let
    FilasEmpleadosBruto = Table.RowCount(stg_Empleados),
    FilasEmpleados = Table.RowCount(stg_Empleados_Dedup),
    FilasNominaBruto = Table.RowCount(stg_Nomina),
    FilasNomina = Table.RowCount(stg_Nomina_Dedup),
    Conteo = Table.Group(dq_incidencias, {"ReglaID"}, {{"FilasKO", each Table.RowCount(_), Int64.Type}}),
    Cruce = Table.NestedJoin(ref_ReglasCalidad, {"ReglaID"}, Conteo, {"ReglaID"}, "C", JoinKind.LeftOuter),
    Expandida = Table.ExpandTableColumn(Cruce, "C", {"FilasKO"}),
    SinNulos = Table.ReplaceValue(Expandida, null, 0, Replacer.ReplaceValue, {"FilasKO"}),
    Evaluadas = Table.AddColumn(SinNulos, "FilasEvaluadas", each
        if [ReglaID] = "DQ-E01" then FilasEmpleadosBruto
        else if [ReglaID] = "DQ-N01" then FilasNominaBruto
        else if [Tabla] = "empleados" then FilasEmpleados
        else FilasNomina, Int64.Type),
    Cumplimiento = Table.AddColumn(Evaluadas, "PctCumplimiento", each 1 - [FilasKO] / [FilasEvaluadas], type number),
    Semaforo = Table.AddColumn(Cumplimiento, "Semaforo", each
        if [FilasKO] = 0 then "OK"
        else if [Severidad] = "Alta" then "Bloqueante"
        else "Revisar", type text),
    Tipado = Table.TransformColumnTypes(Semaforo, {{"FilasKO", Int64.Type}}),
    Columnas = Table.SelectColumns(Tipado, {"ReglaID", "Tabla", "Dimension", "Severidad", "Descripcion", "Accion", "FilasEvaluadas", "FilasKO", "PctCumplimiento", "Semaforo"})
in
    Columnas
