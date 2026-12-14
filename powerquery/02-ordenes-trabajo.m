// Consulta: Órdenes de trabajo
// Origen: Forestry Work Orders (NYC Open Data), órdenes de contratos de plantación creadas desde 2018.
// Se descargó por número de contrato y no por fecha de actualización: las órdenes que nunca
// se cerraron tampoco se actualizaron, y un filtro por actualización las dejaba afuera.
let
  // Carga el CSV. La ruta es local: cambiala por la de tu carpeta data.
  Origen = Csv.Document(File.Contents("C:\Users\perro\OneDrive\Desktop\Portfolio\analisis-control-contratistas\data\ordenes-trabajo.csv"), [Delimiter = ",", Columns = 15, Encoding = 65001]),
  #"Encabezados promovidos" = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),

  // Tipos con configuración regional en inglés (Estados Unidos) para leer bien las fechas del origen.
  #"Tipo de columna cambiado" = Table.TransformColumnTypes(#"Encabezados promovidos", {{"objectid", Int64.Type}, {"wotype", type text}, {"wocategory", type text}, {"wostatus", type text}, {"wopriority", type text}, {"boroughcode", type text}, {"woentity", type text}, {"wocontract", type text}, {"createddate", type datetime}, {"actualfinishdate", type datetime}, {"closeddate", type datetime}, {"canceldate", type datetime}, {"cancelreason", type text}, {"updateddate", type datetime}, {"inspectionglobalid", type text}}, "en-US"),

  // Nombres en español. Las claves (objectid, inspectionglobalid, wocontract) quedan con su nombre
  // original y se ocultan en el modelo.
  #"Columnas con nombre cambiado" = Table.RenameColumns(#"Tipo de columna cambiado",{{"wotype", "Tipo de trabajo"}, {"wostatus", "Estado de la orden"}, {"wopriority", "Prioridad"}, {"wocategory", "Categoría"}, {"createddate", "Fecha de creación"}, {"closeddate", "Fecha de cierre"}, {"cancelreason", "Motivo de cancelación"}})
in
  #"Columnas con nombre cambiado"
