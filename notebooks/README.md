# Exploración en Python

Esta carpeta contiene el notebook con el que se replicó en Python el análisis de morosidad hecho en SQL. Sirve como segunda verificación de los resultados y como práctica de `pandas` y `matplotlib`.

## Archivo

| Archivo | Qué contiene |
|---|---|
| `exploracion.ipynb` | Carga del dataset, revisión de nulos, tasa de mora general y por segmentos, y gráficos de barras. |

## Qué se hizo

1. **Carga y revisión:** lectura de `data.csv` (8,399 filas y 14 columnas) y conteo de celdas vacías por columna.
2. **Tasa de mora general:** promedio de la columna `mora`, que vale 0 o 1.
3. **Tasa de mora por nivel educativo:** `groupby` con gráfico de barras horizontales.
4. **Tasa de mora por tipo de vivienda.**
5. **Tasa de mora con y sin historial financiero:** se identifican los clientes sin historial con `df["exp_sf"].isna()`.
6. **Comparación con SQL y Power BI:** se comprobó que las cifras coinciden.

## Resultados principales

| Indicador | Resultado |
|---|---|
| Clientes y columnas | 8,399 y 14 |
| Celdas vacías | `exp_sf`: 1,830 · `linea_sf`: 1,127 · `deuda_sf`: 461 |
| Tasa de mora general | 70.4% |
| Universitaria, técnica y secundaria | 64.0%, 79.1% y 80.5% |
| Vivienda alquilada, familiar y propia | 79.4%, 72.1% y 65.6% |
| Sin historial frente a con historial | 79.9% frente a 67.8% |

Los resultados coinciden con los obtenidos en SQL (`sql/`) y con los del dashboard (`powerbi/`).

## Librerías

- `pandas`: lectura y agrupación de datos.
- `matplotlib`: gráficos.
- `jupyter`: para ejecutar el notebook.

## Alcance y limitaciones

- Es una exploración básica: no incluye limpieza avanzada ni modelos predictivos.
- No se eliminaron las filas repetidas (28%), porque el dataset no tiene identificador de cliente.
- Los resultados describen asociaciones, no relaciones de causa y efecto.

## Próximos pasos

- Crear variables nuevas, como la deuda sobre el ingreso.
- Incorporar las 6 columnas que no se usaron.
- Entrenar una regresión logística y evaluarla con el AUC.
