-- Check the SRID assigned to each scenario geometry

SELECT
    id,
    measure_type,
    ST_SRID(geom) AS srid
FROM scenario_change_demo
ORDER BY id;
