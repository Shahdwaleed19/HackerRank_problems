SET NOCOUNT ON;

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
WITH Submission_CTE AS (
    SELECT
        challenge_id,
        SUM(total_submissions) AS total_submissions,
        SUM(total_accepted_submissions) AS total_accepted_submissions
    FROM Submission_Stats
    GROUP BY challenge_id
),Views_CTE AS (
    SELECT
        challenge_id,
        SUM(total_views) AS total_views,
        SUM(total_unique_views) AS total_unique_views
    FROM View_Stats
    GROUP BY challenge_id
),Main_CTE AS(
    SELECT
        ch.challenge_id as challenge_id,
        s.total_submissions as total_submissions,
        s.total_accepted_submissions as total_accepted_submissions,
        v.total_views as total_views,
        v.total_unique_views as total_unique_views
    FROM Challenges ch
    LEFT JOIN Views_CTE v
        ON ch.challenge_id = v.challenge_id
    LEFT JOIN Submission_CTE s
        ON ch.challenge_id = s.challenge_id
)
SELECT 
    c.contest_id,
    c.hacker_id,
    c.name,
    SUM(COALESCE(mc.total_submissions, 0)),
    SUM(COALESCE(mc.total_accepted_submissions, 0)),
    SUM(COALESCE(mc.total_views, 0)),
    SUM(COALESCE(mc.total_unique_views, 0))
FROM 
    Main_CTE mc
    LEFT JOIN
    Challenges ch 
    ON ch.challenge_id =mc.challenge_id
    LEFT JOIN 
    Colleges col
    ON col.college_id = ch.college_id
    LEFT JOIN
    Contests c
    ON c.contest_id = col.contest_id
GROUP BY
    c.contest_id,
    c.hacker_id,
    c.name
HAVING
    SUM(COALESCE(mc.total_submissions, 0)) <> 0
    OR SUM(COALESCE(mc.total_accepted_submissions, 0)) <> 0
    OR SUM(COALESCE(mc.total_views, 0)) <> 0
    OR SUM(COALESCE(mc.total_unique_views, 0)) <> 0
;
go
