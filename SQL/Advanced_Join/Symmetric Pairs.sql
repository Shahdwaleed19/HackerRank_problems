SET NOCOUNT ON;

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
SELECT DISTINCT A.X, A.Y
FROM Functions A
JOIN Functions B
ON A.X = B.Y AND A.Y=B.X
WHERE
    A.X < A.Y
UNION
SELECT X, Y
FROM Functions
WHERE X = Y
GROUP BY X, Y
HAVING COUNT(*) >1
ORDER BY X;

go
