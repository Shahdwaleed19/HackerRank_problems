
SELECT 
    hacker_id,
    name
    -- count(DISTINCT challenge_id)
FROM
(
SELECT 
    h.hacker_id,
    h.name,
    ch.challenge_id,
    d.score as difficulty_score,
    s.score as sub_score
FROM
    Hackers h
JOIN
    Submissions s
    ON s.hacker_id = h.hacker_id
JOIN 
    Challenges ch
    ON ch.challenge_id = s.challenge_id
JOIN 
    Difficulty d
    ON d.difficulty_level = ch.difficulty_level
WHERE
    d.score = s.score
) T
GROUP BY
    hacker_id,name
HAVING
    count(DISTINCT challenge_id) > 1
ORDER BY
    count(DISTINCT challenge_id) desc, hacker_id asc
