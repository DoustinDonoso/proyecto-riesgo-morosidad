# Scripts SQL

Esta carpeta contiene los scripts de MySQL con los que se cargaron, revisaron y analizaron los datos de morosidad.

## Archivos

| Archivo | Qué hace |
|---|---|
| `01_crear_tablas.sql` | Crea el esquema `riesgo`, la tabla temporal `clientes_raw` (todas las columnas como texto) y la tabla final `clientes` con los tipos de datos correctos. |
| `02_consultas.sql` | consultas de análisis. Cada una indica la pregunta que responde . |

## Cómo ejecutarlos

1. En MySQL Workbench, abre `01_crear_tablas.sql` y ejecuta la primera parte, hasta crear la tabla `clientes_raw`.
2. Importa `data/data.csv` en `clientes_raw`: clic derecho sobre la tabla → *Table Data Import Wizard* → *Use existing table*.
3. Ejecuta la segunda parte de `01_crear_tablas.sql`, que crea la tabla `clientes`.
4. Comprueba la carga:
   - `SELECT COUNT(*) FROM clientes;` debe dar **8399**.
   - `SELECT COUNT(*) FROM clientes WHERE exp_sf IS NULL;` debe dar **1830**.
5. Ejecuta `02_consultas.sql`.
   
## Decisiones de diseño

- **Importación en dos pasos (texto y luego `CAST`):** las celdas vacías se convierten en `NULL` con `NULLIF`. Así se distinguen de los ceros reales, que son frecuentes en `exp_sf`, `linea_sf` y `deuda_sf`.
- **No se eliminaron filas repetidas:** son el 28% de la base y no existe un identificador de cliente para confirmar si son duplicados reales.
- **Se analizaron 8 de las 14 columnas:** `mora`, `edad`, `ingreso`, `score`, `nivel_educ`, `vivienda`, `zona` y `exp_sf`.
- **Tasa de mora:** como `mora` vale 0 o 1, se calcula con `100 * AVG(mora)`.

## Consultas incluidas

| N.º | Pregunta | Técnicas SQL |
|---|---|---|
| 1 | ¿Cuál es la tasa de mora general? | `AVG`, `ROUND` |
| 2 | ¿Cómo varía por nivel educativo? | `GROUP BY`, `ORDER BY` |
| 3 | ¿Cómo varía por rango de edad? | `CASE WHEN` |
| 4 | ¿Qué zonas con al menos 100 clientes tienen más mora? | `HAVING` |
| 5 | ¿Tienen más mora los clientes sin historial? | `CASE WHEN`, `IS NULL` |
| 6 | ¿Cómo varía por tipo de vivienda? | `GROUP BY` |
| 7 | ¿Cómo se compara el score bajo con el alto? | `WHERE` |
| 8 | ¿Cómo varía por rango de ingreso? | `CASE WHEN` |
| 9 | ¿Qué 5 zonas (con al menos 100 clientes) tienen menos mora? | `ORDER BY ... ASC`, `LIMIT` |
| 10 | ¿Cuál es la mora de universitarios con vivienda propia? | `WHERE`, `AND` |

## Resultados de referencia

Sirven para comprobar que la carga y las consultas son correctas.

| Consulta | Resultado |
|---|---|
| Tasa de mora general | 70.4% |
| Universitaria, técnica y secundaria | 64.0%, 79.1% y 80.5% |
| Vivienda alquilada, familiar y propia | 79.4%, 72.1% y 65.6% |
| Sin historial frente a con historial | 79.9% frente a 67.8% |
| Score menor a 180 frente a mayor a 215 | 84.1% frente a 56.8% |
| Universitarios con vivienda propia | 58.1% (1,409 clientes) |

## Requisitos

- MySQL Workbench.
- Permiso para crear esquemas en tu servidor local.
