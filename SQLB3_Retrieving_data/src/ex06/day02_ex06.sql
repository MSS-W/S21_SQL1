SELECT 
    m.pizza_name,
    pz.name AS pizzeria_name
FROM person p
    INNER JOIN person_order po ON p.id = po.person_id
    INNER JOIN menu m ON m.id = po.menu_id
    INNER JOIN pizzeria pz ON pz.id = m.pizzeria_id
WHERE p.name IN ('Denis', 'Anna')
ORDER BY
    m.pizza_name ASC,
    pz.name ASC;
