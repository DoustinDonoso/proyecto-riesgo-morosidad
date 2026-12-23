# Documentación

Esta carpeta reúne los documentos con los que se comunican los resultados del proyecto de riesgo de morosidad crediticia: el resumen ejecutivo y el dashboard en PDF.

## Empieza por aquí

**Si tienes dos minutos, lee el [resumen ejecutivo](./Resumen%20ejecutivo.pdf).** En una sola página encontrarás el objetivo, los hallazgos clave, los gráficos, las recomendaciones y las limitaciones del análisis.

[![Vista previa del resumen ejecutivo](./img/Resumen%20ejecutivo_preview.png)](./Resumen%20ejecutivo.pdf)

*Haz clic en la imagen para abrir el PDF.*

## Contenido

| Archivo | Qué es | Para quién |
|---|---|---|
| [`Resumen_ejecutivo.pdf`](./Resumen%20ejecutivo.pdf) | Resumen de una página (A4) con objetivo, hallazgos, gráfico de mora por ingreso, comparación de segmentos, concentración por zona, recomendaciones y limitaciones. | Quien quiera entender el análisis sin ver código. |
| [`dashboard.pdf`](./PDF%20dashboard.pdf) | Exportación del dashboard de Power BI (2 páginas): resumen general y zonas e historial financiero. | Quien quiera ver las visualizaciones sin abrir Power BI. |

## El análisis en 30 segundos

- **El 70.4% de los 8,399 clientes está en mora.** El valor más bajo entre los segmentos analizados es 55.9%.
- **El ingreso separa el riesgo.** La mora baja de 85.1% (ingreso menor a 1,200) a 55.9% (ingreso de 6,000 o más).
- **El score no basta.** Aun con score mayor a 215, el 56.8% de los clientes está en mora.

¿Quieres saber qué perfiles tienen más riesgo, dónde se concentra y qué se recomienda hacer? **Continúa con el [resumen ejecutivo](./Resumen%20ejecutivo.pdf).**

## Cómo seguir explorando el proyecto

1. Lee el [resumen ejecutivo](./Resumen%20ejecutivo.pdf).
2. Revisa las visualizaciones en [`PDF dashboard.pdf`](./PDF%20dashboard.pdf).
3. Mira las consultas que respaldan cada cifra en [`../sql/`](../sql/).
4. Abre el dashboard interactivo en [`../powerbi/`](../powerbi/).
5. Consulta la réplica del análisis en Python en [`../notebooks/`](../notebooks/).

Para la descripción general del proyecto, vuelve al [README principal](../README.md).

## Notas

- Todas las cifras se calcularon sobre la base completa de 8,399 clientes.
- Los resultados muestran asociaciones, no relaciones de causa y efecto. Las limitaciones completas están en el resumen ejecutivo.
- Fuente de los datos: dataset *BankDefaultAnalysis* en [Kaggle](https://www.kaggle.com/datasets/luishcaldernb/morosidad), publicado por luishcaldernb.
