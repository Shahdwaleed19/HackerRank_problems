SET NOCOUNT ON;

SELECT 
    id,
    age,
    coins_needed,
    power
FROM(
SELECT
    w.id,
    wp.age,
    w.coins_needed,
    w.power,
    DENSE_RANK() OVER(PARTITION BY wp.age,w.power ORDER BY w.coins_needed) as r
FROM
    Wands w 
LEFT JOIN
    Wands_Property wp 
    ON w.code = wp.code
WHERE
    wp.is_evil = 0
) T
WHERE 
    r=1
ORDER BY
    power DESC,
    age DESC
go
