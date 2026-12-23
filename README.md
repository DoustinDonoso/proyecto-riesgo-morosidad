# Proyecto-Riesgo-Morosidad
Análisis de riesgo de morosidad con SQL, Python y Power BI

# Análisis de riesgo de morosidad crediticia

Proyecto de análisis de datos con **SQL (MySQL)**, **Python** y **Power BI** que identifica qué perfiles de clientes tienen mayor tasa de mora en una entidad financiera.

[`PDF dashboard.pdf`](https://github.com/DoustinDonoso/proyecto-riesgo-morosidad/blob/main/docs/PDF%20dashboard.pdf)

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
| Tasa de mora general | 5,915 de 8,399 clientes están en mora: 70.4% |
| Nivel educativo | La mora es de 64.0% en universitarios, frente a 79.1% en técnicos y 80.5% en secundaria. “Sin educación” (66.7%) tiene solo 42 clientes |
| Tipo de vivienda | 65.6% en quienes tienen vivienda propia, 72.1% en vivienda familiar y 79.4% en alquilada |
| Edad  | Baja con la edad: 85.5% entre 20 y 24 años, 71.5% entre 25 y 34, 68.6% entre 35 y 49, y 62.5% a partir de los 50. |
| Ingreso | Baja al subir el ingreso: 85.1% con menos de 1,200, 74.2% entre 1,200 y 2,999, 64.1% entre 3,000 y 5,999 y 55.9% con 6,000 o más. |
| Zonas con mayor mora (con al menos 100 clientes) | Las más altas: Loreto (93.2%), Piura (85.3%) e Ica (78.3%). Las más bajas: Arequipa (55.9%) y Lima (67.4%). |
| Clientes sin historial financiero | 79.9% en quienes no tienen historial (1,830 clientes) frente a 67.8% en quienes sí lo tienen (6,569). |

El detalle está en el [resumen ejecutivo](docs/Resumen%20ejecutivo.pdf).

## Limitaciones

- 28% de las filas están repetidas y el dataset no tiene identificador de cliente, por lo que no se pudo confirmar si son duplicados reales. No se eliminaron.
- La tasa general de mora es inusualmente alta (70%) y no se pudo confirmar la definición exacta de `mora`.
- Los resultados muestran asociaciones, no relaciones de causa y efecto.
- Se usaron 8 de las 14 columnas disponibles.

## Próximos pasos

- Incorporar las columnas restantes y tratar inconsistencias.
- Entrenar un modelo de regresión logística para predecir la mora.
- Conectar Power BI directamente a la base de datos.
