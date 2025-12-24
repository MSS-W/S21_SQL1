SELECT 
    COALESCE(p.name, '-') AS person_name, 
    pv.visit_date, 
    COALESCE(pz.name, '-') AS pizzeria_name
FROM person p
FULL JOIN (
    SELECT person_id, pizzeria_id, visit_date 
    FROM person_visits
    WHERE visit_date BETWEEN '2022-01-01' AND '2022-01-03'
) AS pv ON p.id = pv.person_id
FULL JOIN pizzeria pz ON pz.id = pv.pizzeria_id
ORDER BY 
    COALESCE(p.name, '-') ASC,
    pv.visit_date ASC,
    COALESCE(pz.name, '-') ASC;
