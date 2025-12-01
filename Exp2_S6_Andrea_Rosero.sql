---------------------------------------------
/* CASO 1: Reportería de Asesorías */
----------------------------------------------
-- Reporte de profesionales versátiles (Banca y Retail)
-- conteo y sumatorias por sector y totales generales
-- Utilizando SET OPERATORS en la subconsulta para filtrar profesionales
-- que han realizado asesorías en ambos sectores    
SELECT 
    p.id_profesional AS "ID",
    p.appaterno || ' ' || p.apmaterno || ' ' || p.nombre AS "PROFESIONAL",
    COUNT(CASE WHEN e.cod_sector = 3 THEN 1 END) AS "NRO ASESORIA BANCA",
    TO_CHAR(SUM(CASE WHEN e.cod_sector = 3 THEN a.honorario ELSE 0 END), '$999G999G999') AS "MONTO_TOTAL_BANCA",
    COUNT(CASE WHEN e.cod_sector = 4 THEN 1 END) AS "NRO ASESORIA RETAIL",
    TO_CHAR(SUM(CASE WHEN e.cod_sector = 4 THEN a.honorario ELSE 0 END), '$999G999G999') AS "MONTO_TOTAL_RETAIL",
    COUNT(a.honorario) AS "TOTAL ASESORIAS",
    TO_CHAR(SUM(a.honorario), '$999G999G999') AS "TOTAL HONORARIOS"
FROM 
    profesional p
    JOIN asesoria a ON p.id_profesional = a.id_profesional
    JOIN empresa e ON a.cod_empresa = e.cod_empresa
WHERE 
    p.id_profesional IN (
        -- Subconsulta usando SET OPERATOR para filtrar solo los versátiles
        SELECT id_profesional 
        FROM asesoria a 
        JOIN empresa e ON a.cod_empresa = e.cod_empresa 
        WHERE e.cod_sector = 3 -- Banca
        INTERSECT
        SELECT id_profesional 
        FROM asesoria a 
        JOIN empresa e ON a.cod_empresa = e.cod_empresa 
        WHERE e.cod_sector = 4 -- Retail
    )
    AND e.cod_sector IN (3, 4) -- Solo sumarizar Banca y Retail para el reporte
GROUP BY 
    p.id_profesional, p.appaterno, p.apmaterno, p.nombre
ORDER BY 
    p.id_profesional ASC;



---------------------------------------------
/* CASO 2: Resumen de Honorarios */
----------------------------------------------

-- 1. Eliminamos la tabla si ya existe para evitar errores al re-ejecutar
DROP TABLE REPORTE_MES;

-- 2. Creamos la tabla poblándola directamente (CTAS)
CREATE TABLE REPORTE_MES AS
SELECT 
    p.id_profesional AS ID_PROF,
    p.appaterno || ' ' || p.apmaterno || ' ' || p.nombre AS NOMBRE_COMPLETO,
    pr.nombre_profesion AS NOMBRE_PROFESION,
    c.nom_comuna AS NOM_COMUNA,
    COUNT(a.honorario) AS NRO_ASESORIAS,
    SUM(a.honorario) AS MONTO_TOTAL_HONORARIOS,
    ROUND(AVG(a.honorario)) AS PROMEDIO_HONORARIO,
    MIN(a.honorario) AS HONORARIO_MINIMO,
    MAX(a.honorario) AS HONORARIO_MAXIMO
FROM 
    profesional p
    JOIN profesion pr ON p.cod_profesion = pr.cod_profesion
    JOIN comuna c ON p.cod_comuna = c.cod_comuna
    JOIN asesoria a ON p.id_profesional = a.id_profesional
WHERE 
    -- Filtro dinámico: Abril (04) del año pasado (SYSDATE - 1 año)
    EXTRACT(MONTH FROM a.fin_asesoria) = 4 
    AND EXTRACT(YEAR FROM a.fin_asesoria) = EXTRACT(YEAR FROM SYSDATE) - 1
GROUP BY 
    p.id_profesional,
    p.appaterno || ' ' || p.apmaterno || ' ' || p.nombre,
    pr.nombre_profesion,
    c.nom_comuna
ORDER BY 
    ID_PROF ASC;

-- 3. Verificamos el contenido
SELECT * FROM REPORTE_MES;


---------------------------------------------
/* CASO 3: Modificación de Honorarios */
----------------------------------------------

/* CASO 3.1: REPORTE ANTES DE LA MODIFICACIÓN (Figura 4) */
SELECT 
    SUM(a.honorario) AS HONORARIO,
    p.id_profesional,
    p.numrun_prof,
    p.sueldo
FROM 
    profesional p
    JOIN asesoria a ON p.id_profesional = a.id_profesional
WHERE 
 -- Filtro dinámico: Mazo (03) del año pasado (SYSDATE - 1 año)
    EXTRACT(MONTH FROM a.fin_asesoria) = 3 
    AND EXTRACT(YEAR FROM a.fin_asesoria) = EXTRACT(YEAR FROM SYSDATE) - 1
GROUP BY 
    p.id_profesional, p.numrun_prof, p.sueldo
ORDER BY 
    p.id_profesional;

/* CASO 3.2: SENTENCIA DML (UPDATE) */
UPDATE profesional p
SET sueldo = (
    SELECT 
        CASE 
            WHEN SUM(a.honorario) < 1000000 THEN ROUND(p.sueldo * 1.10) -- Aumento del 10%
            ELSE ROUND(p.sueldo * 1.15)                                 -- Aumento del 15%
        END
    FROM asesoria a
    WHERE a.id_profesional = p.id_profesional
      AND EXTRACT(MONTH FROM a.fin_asesoria) = 3
      AND EXTRACT(YEAR FROM a.fin_asesoria) = EXTRACT(YEAR FROM SYSDATE) - 1
    GROUP BY a.id_profesional
)
WHERE EXISTS (
    -- Solo se actualiza a quienes tuvieron asesorías en esa fecha
    SELECT 1 
    FROM asesoria a
    WHERE a.id_profesional = p.id_profesional
      AND EXTRACT(MONTH FROM a.fin_asesoria) = 3
      AND EXTRACT(YEAR FROM a.fin_asesoria) = EXTRACT(YEAR FROM SYSDATE) - 1
);

COMMIT;

/* CASO 3.3: REPORTE DESPUÉS DE LA MODIFICACIÓN (Figura 5) */
SELECT 
    SUM(a.honorario) AS HONORARIO,
    p.id_profesional,
    p.numrun_prof,
    p.sueldo
FROM 
    profesional p
    JOIN asesoria a ON p.id_profesional = a.id_profesional
WHERE 
    EXTRACT(MONTH FROM a.fin_asesoria) = 3 
    AND EXTRACT(YEAR FROM a.fin_asesoria) = EXTRACT(YEAR FROM SYSDATE) - 1
GROUP BY 
    p.id_profesional, p.numrun_prof, p.sueldo
ORDER BY 
    p.id_profesional;







