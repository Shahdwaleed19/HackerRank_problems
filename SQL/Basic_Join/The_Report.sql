SET NOCOUNT ON;

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
-- SELECT * FROM Students
SELECT 
*
FROM(
    SELECT 
        CASE
        WHEN Grade < 8 THEN NULL
        ELSE Name
        END AS Name,
        CASE 
        WHEN Marks<=MAX_MARK AND MARKS>= MIN_MARK THEN Grade
        END AS Grade,
        Marks
    FROM
        Students 
    CROSS JOIN
        Grades 
)  T
WHERE Grade is not NULL
ORDER BY
Grade DESC,Name ASC,MARKS ASC
go
