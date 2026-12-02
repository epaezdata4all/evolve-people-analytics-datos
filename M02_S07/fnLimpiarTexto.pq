// fnLimpiarTexto: quita espacios (también el no separable), caracteres invisibles
// y convierte los textos vacíos en null.
(valor as any) as nullable text =>
let
    Texto = if valor = null then null else Text.From(valor),
    SinNbsp = if Texto = null then null else Text.Replace(Texto, Character.FromNumber(160), " "),
    Limpio = if SinNbsp = null then null else Text.Clean(Text.Trim(SinNbsp)),
    Resultado = if Limpio = null or Limpio = "" then null else Limpio
in
    Resultado
