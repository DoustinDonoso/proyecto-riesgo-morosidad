# Proyecto-Riesgo-Morosidad
Análisis de riesgo de morosidad con SQL, Python y Power BI

# Análisis de riesgo de morosidad crediticia

Proyecto de análisis de datos con **SQL (MySQL)**, **Python** y **Power BI** que identifica qué perfiles de clientes tienen mayor tasa de mora en una entidad financiera.

![Página 1 del dashboard](docs/img/dashboard_pagina1.png)
![Página 2 del dashboard](docs/img/dashboard_pagina2.png)

## Objetivo

Responder a la pregunta: **¿qué tipo de clientes tiene más probabilidad de no pagar sus créditos?** El análisis busca apoyar decisiones de otorgamiento y seguimiento de créditos.

## Datos

- **Fuente:** dataset *BankDefaultAnalysis* (morosidad del sistema financiero), publicado en Kaggle por luishcaldernb: https://www.kaggle.com/datasets/luishcaldernb/morosidad
- **Tamaño:** 8,399 clientes y 14 columnas.
- **Columnas usadas:** `mora`, `edad`, `ingreso`, `score`, `nivel_educ`, `vivienda`, `zona` y `exp_sf`.
- **Variable objetivo:** `mora` (1 = cliente en mora, 0 = al día).
- **Tasa de mora:** clientes en mora ÷ clientes totales × 100.

## Herramientas

- MySQL Workbench: carga, limpieza y consultas.
- Power BI Desktop: dashboard interactivo.
- Python (pandas, matplotlib): exploración adicional.

## Estructura del repositorio

```
data/        Instrucciones para obtener el dataset
sql/         Scripts de creación de tablas y consultas de análisis
powerbi/     Dashboard (.pbix)
notebooks/   Exploración en Python
docs/        Resumen ejecutivo, PDF del dashboard e imágenes
```

## Hallazgos principales

| Pregunta | Hallazgo |
|---|---|
| Tasa de mora general | [tu cifra]% |
| Nivel educativo | [por ejemplo: la mora es X% en universitarios y Y% en secundaria] |
| Tipo de vivienda | [tu hallazgo con cifras] |
| Edad e ingreso | [tu hallazgo con cifras] |
| Zonas con mayor mora (con al menos 100 clientes) | [zona y tasa] |
| Clientes sin historial financiero | [X% frente a Y% de los clientes con historial] |

El detalle está en el [resumen ejecutivo](docs/resumen_ejecutivo.pdf).

## Limitaciones

- 28% de las filas están repetidas y el dataset no tiene identificador de cliente, por lo que no se pudo confirmar si son duplicados reales. No se eliminaron.
- La tasa general de mora es inusualmente alta (70%) y no se pudo confirmar la definición exacta de `mora`.
- Los resultados muestran asociaciones, no relaciones de causa y efecto.
- Se usaron 8 de las 14 columnas disponibles.

## Próximos pasos

- Incorporar las columnas restantes y tratar inconsistencias.
- Entrenar un modelo de regresión logística para predecir la mora.
- Conectar Power BI directamente a la base de datos.
