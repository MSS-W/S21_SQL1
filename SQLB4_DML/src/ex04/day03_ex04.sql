(SELECT pz.name AS pizzeria_name
FROM person_order po
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
INNER JOIN person p ON po.person_id = p.id
GROUP BY pz.name
EXCEPT
SELECT pz.name AS pizzeria_name
FROM person_order po
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
INNER JOIN person p ON po.person_id = p.id
WHERE p.gender = 'male')

UNION

(SELECT pz.name AS pizzeria_name
FROM person_order po
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
INNER JOIN person p ON po.person_id = p.id
GROUP BY pz.name
EXCEPT
SELECT pz.name AS pizzeria_name
FROM person_order po
INNER JOIN menu m ON po.menu_id = m.id
INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
INNER JOIN person p ON po.person_id = p.id
WHERE p.gender = 'female')

ORDER BY pizzeria_name ASC;
