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
--Improvement for readability
/*
Enter your query here.
*/
WITH CTE_NUM AS(
    SELECT
    hacker_id,
    count(challenge_id) AS count_challenge
    FROM
    Challenges
    GROUP BY 
    hacker_id
)
SELECT  h.hacker_id,
        h.name,
        n.count_challenge
from
Hackers h
JOIN
 CTE_NUM n 
 ON
 h.hacker_id=n.hacker_id
WHERE
n.count_challenge = (SELECT MAX(count_challenge) FROM CTE_NUM)
OR
n.count_challenge in(
    SELECT
    count_challenge
    FROM
    CTE_NUM
    GROUP BY
    count_challenge
    HAVING 
    COUNT(*)=1
)
ORDER BY
n.count_challenge desc,h.hacker_id asc,h.name desc
