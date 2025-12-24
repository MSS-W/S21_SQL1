SELECT DISTINCT
    p.name
FROM person AS p
	INNER JOIN person_order AS po ON p.id = po.person_id
ORDER BY p.name ASC;
