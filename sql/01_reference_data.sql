-- Calculate biotope-value loss, compensation gain, and net balance

WITH changes AS (
    SELECT
        s.id,
        s.measure_type,
        e.biotope_name AS existing_biotope,
        p.biotope_name AS planned_biotope,
        ST_Area(s.geom) AS area_m2,
        s.existing_points,
        s.planned_points,
        (s.planned_points - s.existing_points) * ST_Area(s.geom)
            AS net_points
    FROM scenario_change_demo AS s
    JOIN biotope_reference AS e
        ON e.biotope_code = s.existing_code
    JOIN biotope_reference AS p
        ON p.biotope_code = s.planned_code)
SELECT
    id,
    measure_type,
    existing_biotope,
    planned_biotope,
    area_m2,
    existing_points,
    planned_points,
    net_points,
    SUM(GREATEST(-net_points, 0)) OVER () AS total_loss_points,
    SUM(GREATEST(net_points, 0)) OVER () AS total_gain_points,
    SUM(net_points) OVER () AS balance_points
FROM changes
ORDER BY id;
