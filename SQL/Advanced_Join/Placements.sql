WITH ST AS(
    SELECT
        s.ID,
        s.Name,
        p.Salary
    FROM
        Students s
    LEFT JOIN
        Packages p
        ON p.ID = s.ID
), FD AS (
    SELECT
        f.ID,
        f.Friend_ID ,
        s.Name,
        p.Salary
    FROM
        Friends f
    LEFT JOIN 
        Students s
        ON s.ID = f.Friend_ID
    LEFT JOIN 
        Packages p
        ON p.ID = f.Friend_ID
)

SELECT
    ST.Name
FROM
    ST
LEFT JOIN
    FD
    ON ST.ID = FD.ID
WHERE
    FD.Salary >= ST.Salary
ORDER BY
    FD.Salary
