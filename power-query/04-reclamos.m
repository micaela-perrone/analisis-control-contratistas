// Consulta: Reclamos
// Origen: Forestry Service Requests (NYC Open Data), reclamos vecinales al 311 creados desde 2021.
let
  // Carga el CSV. La ruta es local: cambiala por la de tu carpeta data.
  Origen = Csv.Document(File.Contents("C:\Users\perro\OneDrive\Desktop\Portfolio\analisis-control-contratistas\data\reclamos.csv"), [Delimiter = ",", Columns = 12, QuoteStyle = QuoteStyle.None]),
  #"Encabezados promovidos" = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),

  // Tipos con configuración regional en inglés (Estados Unidos).
  #"Tipo de columna cambiado" = Table.TransformColumnTypes(#"Encabezados promovidos", {{"globalid", type text}, {"complaintnumber", type text}, {"srcategory", type text}, {"srtype", type text}, {"srpriority", type text}, {"srsource", type text}, {"srstatus", type text}, {"srresolution", type text}, {"boroughcode", type text}, {"initiateddate", type datetime}, {"createddate", type datetime}, {"closeddate", type datetime}}, "en-US"),

  // initiateddate se quita: el análisis usa la fecha de creación del reclamo.
  #"Columnas quitadas" = Table.RemoveColumns(#"Tipo de columna cambiado", {"initiateddate"}),

  // Nombres en español. globalid y boroughcode se ocultan en el modelo.
  #"Columnas con nombre cambiado" = Table.RenameColumns(#"Columnas quitadas",{{"complaintnumber", "Número 311"}, {"srcategory", "Categoría del reclamo"}, {"srtype", "Tipo de reclamo"}, {"srpriority", "Prioridad del reclamo"}, {"srsource", "Canal del reclamo"}, {"srstatus", "Estado del reclamo"}, {"srresolution", "Resolución"}, {"createddate", "Fecha del reclamo"}, {"closeddate", "Fecha de cierre del reclamo"}})
in
  #"Columnas con nombre cambiado"
