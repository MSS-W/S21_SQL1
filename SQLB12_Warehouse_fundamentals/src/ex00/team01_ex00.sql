WITH latest_currency AS (
    SELECT
        id,
        name,
        rate_to_usd,
        ROW_NUMBER() OVER (PARTITION BY id ORDER BY updated DESC) AS rn
    FROM currency
),
balance_agg AS (
    SELECT 
        user_id,
        type,
        currency_id,
        SUM(money) AS volume
    FROM balance
    GROUP BY user_id, type, currency_id
)
SELECT
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    b.type,
    b.volume,
    COALESCE(c.name, 'not defined') AS currency_name,
    COALESCE(c.rate_to_usd, 1) AS last_rate_to_usd,
    b.volume * COALESCE(c.rate_to_usd, 1) AS total_volume_in_usd
FROM balance_agg b
LEFT JOIN "user" u ON b.user_id = u.id
LEFT JOIN latest_currency c ON b.currency_id = c.id AND c.rn = 1
ORDER BY
    COALESCE(u.name, 'not defined') DESC,
    COALESCE(u.lastname, 'not defined') ASC,
    b.type ASC;
