SELECT p.name
FROM person p
WHERE p.gender = 'female'
    AND EXISTS (
        SELECT 1 
        FROM person_order po
        INNER JOIN menu m ON po.menu_id = m.id
        WHERE po.person_id = p.id
        AND m.pizza_name IN ('pepperoni pizza')
    )
    AND EXISTS (
        SELECT 1 
        FROM person_order po
        INNER JOIN menu m ON po.menu_id = m.id
        WHERE po.person_id = p.id
        AND m.pizza_name IN ('cheese pizza')
    )
ORDER BY p.name ASC;
