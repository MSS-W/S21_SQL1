CREATE VIEW v_price_with_discount AS
SELECT 
    p.name AS person_name,
    m.pizza_name,
    m.price,
    CAST((m.price - m.price * 0.1) AS INTEGER) AS discount_price
FROM person p
INNER JOIN person_order po ON p.id = po.person_id
INNER JOIN menu m ON po.menu_id = m.id
ORDER BY
    p.name ASC,
    pizza_name ASC;

SELECT *
FROM v_price_with_discount;
