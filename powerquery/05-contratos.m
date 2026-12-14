// Consulta: Contratos (tabla de dimensión)
// Se construye a partir de las órdenes de trabajo: una fila por contrato, con su distrito y su año.
// Permite filtrar y rankear por contrato sin repetir datos en la tabla de órdenes (modelo en estrella).
let
  // Parte de la consulta Órdenes de trabajo, no de un archivo.
  Origen = #"Órdenes de trabajo",
  #"Solo contrato" = Table.SelectColumns(Origen, {"wocontract"}),
  #"Sin duplicados" = Table.Distinct(#"Solo contrato"),
  #"Sin vacíos" = Table.SelectRows(#"Sin duplicados", each [wocontract] <> null and [wocontract] <> ""),
  #"Columna renombrada" = Table.RenameColumns(#"Sin vacíos", {{"wocontract", "Contrato"}}),

  // Distrito deducido de la primera letra del código. CNY = contratos de alcance municipal.
  #"Distrito agregado" = Table.AddColumn(#"Columna renombrada", "Distrito", each
      if Text.StartsWith([Contrato], "CNY") then "Toda la ciudad"
      else if Text.StartsWith([Contrato], "B") then "Brooklyn"
      else if Text.StartsWith([Contrato], "Q") then "Queens"
      else if Text.StartsWith([Contrato], "X") then "Bronx"
      else if Text.StartsWith([Contrato], "M") then "Manhattan"
      else if Text.StartsWith([Contrato], "R") then "Staten Island"
      else "Sin dato", type text),

  // Año del contrato: los dos dígitos anteriores a la "M" (BG-523M = 2023). Probablemente es el año fiscal.
  #"Año agregado" = Table.AddColumn(#"Distrito agregado", "Año del contrato", each
      "20" & Text.End(Text.BeforeDelimiter(Text.AfterDelimiter([Contrato], "-"), "M"), 2), type text)
in
  #"Año agregado"
