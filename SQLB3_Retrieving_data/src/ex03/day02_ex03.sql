WITH filtered_visits AS (
    SELECT pv.visit_date
    FROM person_visits pv
    WHERE (pv.person_id = 1 OR pv.person_id = 2)
        AND pv.visit_date BETWEEN '2022-01-01' AND '2022-01-10'
)
SELECT series.missing_date::date
FROM generate_series('2022-01-01'::date, '2022-01-10', '1 day') AS series(missing_date)
LEFT JOIN filtered_visits t1 ON series.missing_date = t1.visit_date
WHERE t1.visit_date IS NULL
ORDER BY series.missing_date ASC;
