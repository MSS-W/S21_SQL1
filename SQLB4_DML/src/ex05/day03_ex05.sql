SELECT pz.name AS pizzeria_name
FROM person_visits pv
INNER JOIN person p ON pv.person_id = p.id
INNER JOIN pizzeria pz ON pv.pizzeria_id = pz.id
WHERE p.name = 'Andrey'

EXCEPT

SELECT pz.name AS pizzeria_name
FROM person_order po
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
INNER JOIN person p ON po.person_id = p.id
WHERE p.name = 'Andrey'

ORDER BY pizzeria_name ASC;
