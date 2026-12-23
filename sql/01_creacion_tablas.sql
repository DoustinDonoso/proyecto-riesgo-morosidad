CREATE SCHEMA riesgo;
USE riesgo;

CREATE TABLE clientes_raw (
    mora          VARCHAR(30),
    atraso        VARCHAR(30),
    vivienda      VARCHAR(30),
    edad          VARCHAR(30),
    dias_lab      VARCHAR(30),
    exp_sf        VARCHAR(30),
    nivel_ahorro  VARCHAR(30),
    ingreso       VARCHAR(30),
    linea_sf      VARCHAR(30),
    deuda_sf      VARCHAR(30),
    score         VARCHAR(30),
    zona          VARCHAR(30),
    clasif_sbs    VARCHAR(30),
    nivel_educ    VARCHAR(30)
);

CREATE TABLE clientes AS
SELECT
    CAST(mora AS SIGNED)                    AS mora,
    CAST(atraso AS SIGNED)                  AS atraso,
    vivienda,
    CAST(edad AS SIGNED)                    AS edad,
    CAST(dias_lab AS SIGNED)                AS dias_lab,
    CAST(NULLIF(exp_sf, '') AS DECIMAL(10,2))    AS exp_sf,
    CAST(nivel_ahorro AS SIGNED)            AS nivel_ahorro,
    CAST(ingreso AS DECIMAL(12,2))          AS ingreso,
    CAST(NULLIF(linea_sf, '') AS DECIMAL(12,2))  AS linea_sf,
    CAST(NULLIF(deuda_sf, '') AS DECIMAL(12,2))  AS deuda_sf,
    CAST(score AS SIGNED)                   AS score,
    zona,
    CAST(clasif_sbs AS SIGNED)              AS clasif_sbs,
    nivel_educ
FROM clientes_raw;
