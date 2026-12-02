// Bronze en Power BI Desktop o Excel (Plan B sin conexión). El resto de consultas no cambia.
// Alternativa: Bronze_GitHub.pq también funciona en Power BI Desktop y Excel si tienes Internet.
let
    Origen = Folder.Contents(pRutaKit),
    Bronze = Origen{[Name = "bronze"]}[Content]
in
    Bronze
