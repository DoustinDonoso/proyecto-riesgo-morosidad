SELECT count(*) 
FROM clientes_raw;

SELECT *
FROM clientes;

-- Cuántos clientes totales
SELECT COUNT(*) 
FROM clientes;  

-- Cuántos clientes no tienen historial
SELECT COUNT(*) 
FROM clientes 
WHERE exp_sf IS NULL;  

-- Ver los niveles educativos
SELECT DISTINCT nivel_educ 
FROM clientes;         

-- Ver primeras 10 filas
SELECT * 
FROM clientes 
LIMIT 10;

-- Cuántos clientes hay en cada zona
SELECT zona, COUNT(*) AS clientes
FROM clientes
GROUP BY zona
ORDER BY clientes DESC;

-- Cuántos clientes no tienen historial
SELECT COUNT(*) AS sin_historial
FROM clientes
WHERE exp_sf IS NULL;

-- Tasa de mora general
SELECT ROUND(100 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes;

-- Tasa de mora por nivel educativo
SELECT nivel_educ,
       COUNT(*) AS clientes,
       ROUND(100.0 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes
GROUP BY nivel_educ
ORDER BY tasa_mora_pct DESC;
                    
-- Tasa de mora por rango de edad 
SELECT CASE WHEN edad < 25 THEN '1.- 20-24'
            WHEN edad < 35 THEN '2.- 25-34'
            WHEN edad < 50 THEN '3.- 35-49'
            ELSE '4.- +50' END AS rango_edad,
       COUNT(*) AS clientes,
       ROUND(100.0 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes
GROUP BY rango_edad
ORDER BY rango_edad;

-- Zonas con al menos 100 clientes
SELECT zona,
       COUNT(*) AS clientes,
       ROUND(100.0 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes
GROUP BY zona
HAVING COUNT(*) >= 100
ORDER BY tasa_mora_pct DESC;

-- Clientes con y sin historial
SELECT CASE WHEN exp_sf IS NULL THEN 'Sin historial'
            ELSE 'Con historial' END AS historial,
       COUNT(*) AS clientes,
       ROUND(100.0 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes
GROUP BY historial;

-- Tasa de mora por tipo de vivienda 
SELECT vivienda,
	   ROUND(100 * AVG(mora) ,1) AS tasa_mora_pct
FROM clientes
GROUP BY vivienda;

-- Tasa de mora por score < 180 y > 215
SELECT CASE 
	    WHEN score < 180 THEN 'Score menor a 180'
        WHEN score > 215 THEN 'Score mayor a 215'
        END AS grupo_score,
    COUNT(*) AS clientes,
    ROUND(100.0 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes
WHERE score < 180 OR score > 215
GROUP BY grupo_score;

-- Tasa de mora por ingresos
SELECT CASE 
		WHEN ingreso < 1200 THEN 'Menor a 1,200' 
        WHEN ingreso >= 1200 AND ingreso < 2999 THEN 'Entre 1,200 y 2,999'
        WHEN ingreso >= 3000 AND ingreso < 5999 THEN 'Entre 3,000 y 5,999'
        WHEN ingreso >= 6000 THEN 'Mayor a 6,000'
        END AS grupo_ingresos,
        ROUND(100.0 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes
GROUP BY grupo_ingresos;

-- Tasa de mora por zona con almenos 100 clientes
SELECT 
    zona,
    COUNT(*) AS clientes,
    ROUND(100.0 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes
GROUP BY zona
HAVING COUNT(*) >= 100
ORDER BY tasa_mora_pct ASC
LIMIT 5;

-- Tasa de mora por esrudiantes
SELECT nivel_educ,
	   COUNT(*) AS clientes,
       ROUND(100.0 * AVG(mora), 1) AS tasa_mora_pct
FROM clientes
WHERE nivel_educ = 'UNIVERSITARIA' AND vivienda = 'PROPIA';
