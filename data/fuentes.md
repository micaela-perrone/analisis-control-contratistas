# Fuentes de datos

Las cuatro bases se descargaron desde la API de NYC Open Data con consultas filtradas. Para reproducir el análisis, pegá cada URL en el navegador y guardá el archivo con el nombre indicado.

## certificaciones-2024-2025.csv

Tree Contract Work Details: certificaciones de trabajos por ítem, de enero de 2024 a diciembre de 2025.

```
https://data.cityofnewyork.us/resource/kcfe-uypz.csv?$where=transaction_date between '2024-01-01T00:00:00' and '2025-12-31T23:59:59'&$limit=200000
```

## ordenes-trabajo.csv

Forestry Work Orders: órdenes de contratos de plantación (número de contrato con "G-") creadas desde 2018.

```
https://data.cityofnewyork.us/resource/bdjm-n7q4.csv?$select=objectid,wotype,wocategory,wostatus,wopriority,boroughcode,woentity,wocontract,createddate,actualfinishdate,closeddate,canceldate,cancelreason,updateddate,inspectionglobalid&$where=wocontract%20like%20%27%25G-%25%27%20and%20createddate%3E=%272018-01-01%27&$limit=300000
```

## inspecciones.csv

Forestry Inspections: inspecciones asociadas a un reclamo, creadas desde 2022.

```
https://data.cityofnewyork.us/resource/4pt5-3vv4.csv?$select=globalid,servicerequestglobalid,inspectiontype,inspectionstatus,inspectiondate,createddate,treepointglobalid&$where=servicerequestglobalid%20is%20not%20null%20and%20createddate%3E=%272022-01-01%27&$limit=300000
```

## reclamos.csv

Forestry Service Requests: reclamos vecinales al 311 creados desde 2021.

```
https://data.cityofnewyork.us/resource/mu46-p9is.csv?$select=globalid,complaintnumber,srcategory,srtype,srpriority,srsource,srstatus,srresolution,boroughcode,initiateddate,createddate,closeddate&$where=createddate%3E=%272021-01-01%27&$limit=700000
```

## Cómo se unen

| Desde | Campo | Hacia | Campo |
|---|---|---|---|
| Certificaciones | work_order_id | Órdenes de trabajo | objectid |
| Órdenes de trabajo | inspectionglobalid | Inspecciones | globalid |
| Inspecciones | servicerequestglobalid | Reclamos | globalid |
