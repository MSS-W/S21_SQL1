SELECT
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    c_closest.name AS currency_name,
    b.money * c_closest.rate_to_usd AS currency_in_usd
FROM balance b
LEFT JOIN "user" u ON b.user_id = u.id
LEFT JOIN LATERAL (
    (
        SELECT
            c.id, c.name, c.rate_to_usd
        FROM currency c
        WHERE c.id = b.currency_id
          AND c.updated <= b.updated
        ORDER BY c.updated DESC
        LIMIT 1
    )
    UNION ALL
    (
        SELECT
            c.id, c.name, c.rate_to_usd
        FROM currency c
        WHERE c.id = b.currency_id
          AND NOT EXISTS (
              SELECT 1 FROM currency c2 
              WHERE c2.id = b.currency_id AND c2.updated <= b.updated
          )
        ORDER BY c.updated ASC
        LIMIT 1
    )
    LIMIT 1
) AS c_closest ON true
WHERE c_closest.id IS NOT NULL
ORDER BY
    name DESC,
    lastname ASC,
    currency_name ASC;
