# Control de Contratistas: Reclamos, Órdenes de Trabajo y Certificación

**Control de gestión · Auditoría de contratos · Power Query · DAX · Power BI**

Análisis de US$ 88,7 millones certificados a contratistas de plantación de árboles de NYC Parks en 2024 y 2025. Cruza cuatro bases públicas (reclamos vecinales, inspecciones, órdenes de trabajo y certificaciones) para controlar si lo que se aprueba para pago tiene su orden de trabajo cerrada. Detecta pagos con respaldo dudoso, rankea a los contratistas con semáforos de cierre y de costo, y mide el circuito completo, del reclamo del vecino hasta el pago.

![Dashboard](dashboard/01-resumen.png)

## Ver el proyecto

- **Dashboard en PDF:** [dashboard-control-contratistas.pdf](docs/dashboard-control-contratistas.pdf)
- **Archivo de Power BI:** [descargar el .pbix desde Releases](../../releases) (72 MB)
- **Resumen ejecutivo:** [resumen-ejecutivo-control-contratistas.pdf](docs/resumen-ejecutivo-control-contratistas.pdf)
- **Código:** [consultas de Power Query](power-query) y [medidas y columnas en DAX](dax/modelo-dax.dax)

## Pregunta de decisión

¿Lo que se certifica a los contratistas tiene el respaldo de una orden de trabajo cerrada, y dónde conviene reforzar el control primero?

## Síntesis del caso

| | |
|---|---|
| **Problema** | El cierre de la orden de trabajo es el control que confirma que un trabajo está terminado. Si se certifica sin cerrar, el pago queda respaldado solo por la certificación, y el organismo no puede saber desde el sistema qué está realmente terminado. |
| **KPI y línea base** | 71,9% de órdenes certificadas sin cerrar: 27.210 de 37.842 órdenes, US$ 64,2 millones de los US$ 88,7 millones certificados entre enero de 2024 y diciembre de 2025. |
| **Hallazgo** | Es un problema del proceso, no de una zona: todos los distritos están entre 67,6% y 74,6%. Además, US$ 3,1 millones están certificados sobre órdenes canceladas o que no existen en el sistema. |
| **Recomendación** | Exigir el cierre de la orden como condición para certificar, auditar primero los US$ 3,1 millones con respaldo dudoso y sanear los 10 contratos que concentran el 45% del monto sin cerrar. |
| **Impacto estimado** | Los 10 primeros contratos suman US$ 27,4 millones sin cerrar. Es un diagnóstico sobre datos públicos: no se verificó en campo qué parte de las órdenes abiertas está terminada y solo falta cerrar. |

## Hallazgos principales

1. **7 de cada 10 órdenes certificadas siguen abiertas.** 27.210 de 37.842 órdenes certificadas no están cerradas: US$ 64,2 millones. Contando el estado "Alternate" como cierre, el porcentaje baja a 67,4%: la conclusión se sostiene en los dos escenarios.
2. **Es un problema del proceso, no de una zona.** Los distritos van de 67,6% (Queens) a 74,6% (Brooklyn). La excepción son los contratos de alcance municipal ("Toda la ciudad"), con 86,8%.
3. **Hay US$ 3,1 millones certificados con respaldo dudoso.** 406 órdenes canceladas tienen certificaciones por US$ 1,3 millones, y 747 órdenes certificadas por US$ 1,8 millones no existen en la base de órdenes de trabajo.
4. **Pocos contratos concentran el monto sin cerrar.** Los 3 primeros suman US$ 10,9 millones y los 10 primeros US$ 27,4 millones, el 45% del monto sin cerrar de los contratos evaluados. 17 de 44 contratos tienen alerta alta de cierre.

![Página Ranking del dashboard](dashboard/02-ranking.png)

5. **Seis contratos cuestan más del 20% por encima de su distrito.** El caso más alto supera en 50,6% el costo por orden de su distrito. Dos contratos tienen las dos alertas en alto: casi todas sus órdenes sin cerrar y un costo por encima del distrito.

![Página Detalle del dashboard](dashboard/03-detalle.png)

6. **Del reclamo al pago pasan más de dos años, y la espera está en la inspección.** Mediana de 772 días: 541 del reclamo a la inspección, 0 de la inspección a la orden y 131 de la orden a la certificación. Solo el 4,5% de las órdenes certificadas nació de un reclamo vecinal: el problema de cierre está en la gestión de los contratos, no en los reclamos.

![Página Circuito del dashboard](dashboard/04-circuito.png)

## Propuesta

1. **Exigir el cierre de la orden para certificar**, o que se cierre en un plazo fijo después de certificar. Meta: bajar del 71,9% a menos del 10% en un año.
2. **Auditar los US$ 3,1 millones con respaldo dudoso:** las 406 órdenes canceladas con certificaciones y las 747 órdenes inexistentes.
3. **Sanear por contrato**, empezando por los 10 de mayor monto sin cerrar y por los contratos de "Toda la ciudad". La ficha por contrato del dashboard funciona como lista de trabajo.
4. **Revisar el costo de los seis contratos con alerta alta**, comparando qué ítems certificó cada uno antes de hablar de sobrecosto.
5. **Definir y documentar los estados de las órdenes**, empezando por "Alternate".

Antes de escalar, conviene un piloto de 60 días con los 3 contratos de mayor monto sin cerrar: verificar en campo una muestra de órdenes abiertas para separar cuánto del problema es administrativo (falta cerrar) y cuánto es de ejecución (falta terminar).

## El dashboard

Cuatro páginas con menú lateral, filtros sincronizados de año y distrito, y un tema de colores propio.

- **Resumen:** indicadores principales, anillo de órdenes pagadas sin cerrar, monto certificado por mes comparando 2024 con 2025, los 3 contratos donde reforzar el control primero y % sin cerrar por distrito.
- **Ranking:** los 44 contratos evaluables ordenados por monto sin cerrar, con semáforos de cierre y de costo y un panel que explica los criterios de cada alerta.
- **Detalle:** ficha de un contrato que se abre desde el Ranking con clic derecho (obtención de detalles): indicadores del contrato, monto por mes, estado de sus órdenes pagadas, ítems de mayor monto y costo por orden contra su distrito.
- **Circuito:** recorrido del reclamo al pago con la mediana de días de cada etapa, origen de las órdenes pagadas, alertas de calidad y la depuración aplicada a los datos.
- **Tooltip personalizado:** al pasar el mouse sobre un contrato del Ranking aparece una ficha rápida con sus cuatro indicadores clave.

## Metodología

- **Orden certificada.** Orden de trabajo con al menos una certificación en el período, es decir, con trabajo aprobado para pago.
- **Orden sin cerrar.** Orden certificada cuyo estado es distinto de "Closed".
- **Contrato evaluable.** Contrato con 100 o más órdenes certificadas. Son 44 contratos y concentran el 95,7% del monto. Los contratos más chicos se cuentan en los totales pero no se rankean.
- **Ranking.** Posición por monto certificado sin cerrar, entre los contratos evaluables que permiten los filtros de la página.
- **Alerta de cierre.** Alta: 90% o más de órdenes sin cerrar. Media: 50% a 89%. Baja: menos de 50%.
- **Alerta de costo.** Desvío del costo promedio por orden del contrato contra el promedio de su distrito. Alta: más de +20%. Media: +10% a +20%. Baja: hasta +10%.
- **Tiempos.** Medianas en días, calculadas solo sobre órdenes certificadas. El tiempo de ejecución se mide desde la creación de la orden hasta su primera certificación.
- **Análisis de sensibilidad.** El % sin cerrar se calculó también contando "Alternate" como cierre (67,4%), para verificar que la conclusión no depende de esa interpretación.

## Calidad de los datos

- De 88.038 certificaciones descargadas se excluyeron 1.396 sin ítem o sin costo y 96 de un piloto propio de Parks con costo cero: se analizaron 86.546.
- **Control aritmético:** en el 100% de las certificaciones, precio por cantidad da exactamente el total certificado.
- Las certificaciones combinan unidades distintas (unidades, pies cuadrados y pies lineales), así que las cantidades nunca se suman entre ítems distintos.
- 747 órdenes certificadas (US$ 1,8 millones) no existen en la base de órdenes de trabajo: se mantienen en los totales y se informan como alerta de calidad.
- La primera descarga de órdenes, filtrada por fecha de actualización, dejaba afuera el 71% de las órdenes certificadas, porque las órdenes que nunca se cerraron tampoco se actualizaron. Se volvió a descargar por número de contrato desde 2018.
- La fecha real de finalización está vacía en el 98% de las órdenes, por eso no se usó.
- Las diferencias de fechas negativas se consideran errores de carga y se excluyen de los tiempos.

## Límites del análisis

- Una orden abierta no prueba que el trabajo no se hizo: puede ser un atraso administrativo en el cierre.
- El estado "Alternate" no tiene definición pública. Por experiencia en gestión de órdenes de trabajo, podría tratarse de un cierre alterno o parcial, usado para certificar lo ejecutado bajo una orden de compra antes de continuar el trabajo en una nueva orden. No está confirmado por NYC Parks.
- Se descargaron reclamos desde 2021 e inspecciones desde 2022. Las órdenes que vienen de reclamos anteriores figuran como "sin reclamo", así que los tiempos del circuito son, si algo, una subestimación.
- Las medianas de cada etapa del circuito se calculan sobre grupos de órdenes distintos, por eso no suman la mediana del recorrido completo.
- El distrito y el año del contrato se deducen de su código. Los contratos que empiezan con CNY se tomaron como "Toda la ciudad".
- Los datos muestran asociaciones, no causas.

## Datos

| | |
|---|---|
| **Fuente** | [NYC Open Data](https://opendata.cityofnewyork.us/), sistema de gestión forestal de NYC Parks (ForMS) |
| **Organismo** | NYC Department of Parks & Recreation |
| **País** | Estados Unidos (Nueva York) |
| **Tipo de datos** | Reales, públicos |
| **Bases** | [Tree Contract Work Details](https://data.cityofnewyork.us/d/kcfe-uypz) (certificaciones), [Forestry Work Orders](https://data.cityofnewyork.us/d/bdjm-n7q4) (órdenes), [Forestry Inspections](https://data.cityofnewyork.us/d/4pt5-3vv4) (inspecciones) y [Forestry Service Requests](https://data.cityofnewyork.us/d/mu46-p9is) (reclamos 311) |
| **Alcance** | Certificaciones de enero de 2024 a diciembre de 2025; órdenes de contratos de plantación desde 2018; inspecciones desde 2022; reclamos desde 2021 |
| **Contexto** | Proyecto propio de portfolio. Las preguntas de negocio, las definiciones, las reglas de alerta y el análisis son de elaboración propia. |

Las bases se descargaron con consultas filtradas a la API de NYC Open Data. Las URL de descarga están en [data/fuentes.md](data/fuentes.md) para poder reproducir el análisis.

Los CSV de órdenes y de inspecciones están comprimidos en ZIP para no superar el límite de tamaño de GitHub. `reclamos.csv` no se incluye porque pesa 110 MB: se puede descargar con su URL de `fuentes.md`. El archivo de Power BI está publicado en [Releases](../../releases).

## Estructura del repositorio

```
analisis-control-contratistas
├── README.md
├── data
│   ├── fuentes.md                          # URL de descarga de cada base
│   ├── certificaciones-2024-2025.csv       # certificaciones por ítem
│   ├── ordenes-trabajo.zip                 # órdenes de contratos de plantación desde 2018
│   └── inspecciones.zip                    # inspecciones con reclamo asociado desde 2022
├── power-query                             # código M de cada consulta, comentado
│   ├── 01-certificaciones.m                # tipos, limpieza y nombres en español
│   ├── 02-ordenes-trabajo.m                # órdenes de contratos de plantación
│   ├── 03-inspecciones.m                   # inspecciones con reclamo asociado
│   ├── 04-reclamos.m                       # reclamos 311
│   └── 05-contratos.m                      # dimensión de contratos con distrito y año
├── dax
│   └── modelo-dax.dax                      # calendario, columnas calculadas y todas las medidas, por carpeta
├── dashboard
│   ├── 01-resumen.png                      # página Resumen
│   ├── 02-ranking.png                      # página Ranking
│   ├── 03-detalle.png                      # ficha de un contrato
│   ├── 04-circuito.png                     # página Circuito
│   └── fondos                              # fondos de página y tema de colores
└── docs
    ├── dashboard-control-contratistas.pdf
    └── resumen-ejecutivo-control-contratistas.pdf
```

## Herramientas

**Power Query**
- Tipos de datos asignados con configuración regional en inglés (Estados Unidos), para que los decimales y las fechas del origen se lean bien.
- Filtros de limpieza documentados como pasos con nombre propio.
- **Tabla de dimensión de contratos** construida desde las órdenes, con distrito y año deducidos del código del contrato.

**Modelo de datos**
- **Modelo en estrella:** certificaciones, órdenes, inspecciones y reclamos relacionados de muchos a uno, con dimensiones de contratos y calendario.
- **Tabla calendario** en DAX, marcada como tabla de fechas.
- **Tabla de medidas** con carpetas (Montos, Órdenes y cierre, Tiempos, Ranking y Formato), descripciones en cada medida y columnas técnicas ocultas.

**DAX**

| Función | Para qué se usó |
|---|---|
| **CALCULATE** con **KEEPFILTERS** | Medidas de órdenes y montos sin cerrar que respetan los filtros que ya tiene la página. |
| **CROSSFILTER** | Hacer que los filtros de fecha y distrito lleguen a las columnas de tiempos de las órdenes, solo dentro de la medida. |
| **RANKX** con **ALLSELECTED** | Ranking de contratos que ignora el distrito de cada fila pero respeta los filtros elegidos. |
| **RELATED**, **RELATEDTABLE** y **MINX** | Recorrer la cadena reclamo → inspección → orden y traer la primera certificación de cada orden. |
| **DATEDIFF** y **MEDIAN** | Días entre etapas y medianas de cada tramo del circuito. |
| **SWITCH(TRUE())** y **DIVIDE** | Semáforos de cierre y de costo, y porcentajes sin errores por división por cero. |
| **SELECTEDVALUE**, **REMOVEFILTERS** y **FORMAT** | Costo promedio del distrito de cada contrato, nombre del contrato en la ficha y textos de las tarjetas. |

**Power BI**
- **Obtención de detalles** (drill-through) del Ranking a la ficha de cada contrato, con botón para volver.
- **Tooltip personalizado** con una página propia.
- **Formato condicional** por valor de campo y por reglas para los semáforos, y barras de datos.
- **Segmentaciones sincronizadas** entre páginas y navegación con botones sobre un menú lateral.
- **Diseño:** fondos de página diseñados a medida, tema de colores propio en JSON y visuales transparentes superpuestos.

## Autora

**Micaela Perrone** · Data & BI Analyst
[LinkedIn](https://www.linkedin.com/in/micaela-perrone)
