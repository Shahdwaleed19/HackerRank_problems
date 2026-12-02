WITH MAX_SCORE AS(
SELECT
    hacker_id,
    challenge_id,
    MAX(score) AS max_score
FROM
    Submissions
GROUP BY
    hacker_id,
    challenge_id
)
SELECT 
    Hackers.hacker_id,
    Hackers.name,
    SUM(MAX_SCORE.max_score) AS total_scores
FROM
    Hackers
LEFT JOIN
    MAX_SCORE
    ON Hackers.hacker_id = MAX_SCORE.hacker_id
GROUP BY
    Hackers.hacker_id,
    Hackers.name
HAVING
    SUM(MAX_SCORE.max_score) > 0 AND SUM(MAX_SCORE.max_score) IS NOT NULL
ORDER BY
    SUM(MAX_SCORE.max_score) DESC,
    hacker_id ASC
