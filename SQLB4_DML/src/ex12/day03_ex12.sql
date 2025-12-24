INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT 
    (SELECT COALESCE(MAX(id), 0) FROM person_order) + seq,
    (SELECT id FROM person ORDER BY id LIMIT 1 OFFSET seq - 1),
    (SELECT id FROM menu WHERE pizza_name = 'Greek pizza'),
    '2022-02-25'
FROM generate_series(1, (SELECT COUNT(*) FROM person)) AS seq;
