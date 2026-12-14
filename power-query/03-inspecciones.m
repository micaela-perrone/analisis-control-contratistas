// Consulta: Inspecciones
// Origen: Forestry Inspections (NYC Open Data), inspecciones asociadas a un reclamo, creadas desde 2022.
// Une las órdenes de trabajo con los reclamos 311.
let
  // Carga el CSV. La ruta es local: cambiala por la de tu carpeta data.
  Origen = Csv.Document(File.Contents("C:\Users\perro\OneDrive\Desktop\Portfolio\analisis-control-contratistas\data\inspecciones.csv"), [Delimiter = ",", Columns = 7, QuoteStyle = QuoteStyle.None]),
  #"Encabezados promovidos" = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),

  // Las fechas vienen en formato internacional (año-mes-día), que se lee igual con cualquier configuración regional.
  #"Tipo de columna cambiado" = Table.TransformColumnTypes(#"Encabezados promovidos", {{"globalid", type text}, {"servicerequestglobalid", type text}, {"inspectiontype", type text}, {"inspectionstatus", type text}, {"inspectiondate", type datetime}, {"createddate", type datetime}, {"treepointglobalid", type text}}, "es"),

  // Nombres en español. Las claves (globalid, servicerequestglobalid) se ocultan en el modelo.
  #"Columnas con nombre cambiado" = Table.RenameColumns(#"Tipo de columna cambiado",{{"inspectiontype", "Tipo de inspección"}, {"inspectionstatus", "Estado de la inspección"}, {"inspectiondate", "Fecha de inspección"}, {"createddate", "Fecha de creación de la inspección"}})
in
  #"Columnas con nombre cambiado"
