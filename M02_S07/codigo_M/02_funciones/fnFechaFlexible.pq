// fnFechaFlexible: convierte en fecha valores que llegan como fecha, fecha-hora
// o texto en varios formatos. Si no puede interpretarlo devuelve null (nunca error).
(valor as any) as nullable date =>
let
    Resultado =
        if valor = null then null
        else if Value.Is(valor, type date) then valor
        else if Value.Is(valor, type datetime) then Date.From(valor)
        else
            let
                Texto = Text.Trim(Text.From(valor)),
                Formatos = {"dd/MM/yyyy", "yyyy-MM-dd", "dd-MM-yyyy", "yyyy/MM/dd"},
                Intentos = List.Transform(
                    Formatos,
                    (formato) => try Date.FromText(Texto, [Format = formato, Culture = "es-ES"]) otherwise null
                ),
                Validos = List.RemoveNulls(Intentos)
            in
                if Texto = "" then null else List.First(Validos, null)
in
    Resultado
