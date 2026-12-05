WITH CTE_NUM AS (
    SELECT
        hacker_id,
        COUNT(*) AS count_challenge
    FROM Challenges
    GROUP BY hacker_id
),
CTE_F AS (
    SELECT
        *,
        MAX(count_challenge) OVER() AS max_challenge,
        COUNT(*) OVER(PARTITION BY count_challenge) AS total_challenges
    FROM CTE_NUM
)
SELECT
    h.hacker_id,
    h.name,
    f.count_challenge
FROM Hackers h
JOIN CTE_F f
    ON h.hacker_id = f.hacker_id
WHERE
    f.total_challenges = 1
    OR f.count_challenge = f.max_challenge
ORDER BY
    f.count_challenge DESC,
    h.hacker_id ASC;
