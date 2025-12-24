SELECT name
FROM pizzeria
WHERE id IN (
    SELECT id 
    FROM pizzeria
    EXCEPT 
    SELECT pizzeria_id 
    FROM person_visits
);

SELECT name
FROM pizzeria
WHERE EXISTS (
    SELECT pizzeria.id
    EXCEPT
    SELECT pizzeria_id 
    FROM person_visits
    WHERE pizzeria_id = pizzeria.id
);
