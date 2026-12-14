// Consulta: Certificaciones
// Origen: Tree Contract Work Details (NYC Open Data), certificaciones por ítem de 2024 y 2025.
// Resultado: 86.546 certificaciones, una fila por ítem certificado.
let
  // Carga el CSV. La ruta es local: cambiala por la de tu carpeta data.
  Origen = Csv.Document(File.Contents("C:\Users\perro\OneDrive\Desktop\Portfolio\analisis-control-contratistas\data\certificaciones-2024-2025.csv"), [Delimiter = ",", Columns = 11, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Encabezados promovidos" = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),

  // Tipos con configuración regional en inglés (Estados Unidos): el origen usa punto decimal.
  // item_number queda como texto porque es un código, no un número.
  #"Tipo de columna cambiado con configuración regional" = Table.TransformColumnTypes(#"Encabezados promovidos", {{"transaction_id", Int64.Type}, {"contract_number", type text}, {"work_order_id", Int64.Type}, {"line_item_id", type number}, {"item_number", type text}, {"line_item_description", type text}, {"unit_of_measure", type text}, {"unit_price", type number}, {"units_used", type number}, {"total_cost", type number}, {"transaction_date", type datetime}}, "en-US"),

  // La fecha de certificación se usa por día: se pasa de fecha y hora a fecha.
  #"Tipo de columna cambiado con configuración regional 1" = Table.TransformColumnTypes(#"Tipo de columna cambiado con configuración regional", {{"transaction_date", type date}}, "en-US"),

  // Limpieza: se excluyen 1.396 registros sin ítem o sin costo y 96 de un piloto propio de Parks con costo cero.
  #"Excluir registros sin ítem, sin costo o del piloto propio" = Table.SelectRows(#"Tipo de columna cambiado con configuración regional 1", each [line_item_id] <> null and [total_cost] <> null and [contract_number] <> "IHTP - Pilot"),

  // Nombres en español para las columnas que se muestran en el dashboard.
  #"Columnas con nombre cambiado" = Table.RenameColumns(#"Excluir registros sin ítem, sin costo o del piloto propio",{{"line_item_description", "Ítem"}, {"item_number", "Código de ítem"}, {"unit_of_measure", "Unidad"}, {"unit_price", "Precio unitario"}, {"units_used", "Cantidad"}, {"total_cost", "Costo"}, {"transaction_date", "Fecha de certificación"}})
in
  #"Columnas con nombre cambiado"
