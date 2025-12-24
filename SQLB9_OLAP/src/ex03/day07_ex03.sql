WITH visits AS (
    SELECT
        pz.name,
        COUNT(*) AS count
    FROM person_visits AS pv
    	INNER JOIN pizzeria AS pz ON pz.id = pv.pizzeria_id
    GROUP BY pz.name
),
orders AS (
    SELECT
        pz.name,
        COUNT(*) AS count
    FROM person_order AS po
    	INNER JOIN menu AS m ON m.id = po.menu_id
    	INNER JOIN pizzeria AS pz ON pz.id = m.pizzeria_id
    GROUP BY pz.name
),
combined_data AS (
    SELECT
        name,
        SUM(count) AS total_count
    FROM (
        SELECT
			name,
			count
		FROM visits
		UNION ALL
		SELECT
			name,
			count
		FROM orders
    ) combined
    GROUP BY name
)
SELECT
    name,
    total_count
FROM combined_data
ORDER BY
    total_count DESC,
    name ASC;
