WITH gender_visits AS (
    SELECT 
        pz.name AS pizzeria_name,
        p.gender
    FROM person_visits pv
    INNER JOIN pizzeria pz ON pv.pizzeria_id = pz.id
    INNER JOIN person p ON pv.person_id = p.id
)
SELECT pizzeria_name
FROM (
    SELECT 
        pizzeria_name,
        SUM(CASE WHEN gender = 'female' THEN 1 ELSE 0 END) AS female_visits,
        SUM(CASE WHEN gender = 'male' THEN 1 ELSE 0 END) AS male_visits
    FROM gender_visits
    GROUP BY pizzeria_name
) AS gender_comparison
WHERE female_visits <> male_visits
ORDER BY pizzeria_name ASC;
