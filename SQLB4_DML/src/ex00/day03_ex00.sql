SELECT
    m.pizza_name,
    m.price,
    pz.name AS pizzeria_name,
    pv.visit_date
FROM person p
    INNER JOIN person_visits pv ON p.id = pv.person_id
    INNER JOIN pizzeria pz ON pv.pizzeria_id = pz.id
    INNER JOIN menu m ON pz.id = m.pizzeria_id
WHERE p.name = 'Kate'
    AND m.price BETWEEN 800 AND 1000
ORDER BY 
    m.pizza_name ASC,
    m.price ASC,
    pz.name ASC;
