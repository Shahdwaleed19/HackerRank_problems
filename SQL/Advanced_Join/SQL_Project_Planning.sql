SET NOCOUNT ON;

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
WITH ProjectGroups AS(
    SELECT
    Start_Date,
    End_Date,
    DATEADD(DAY,
    -ROW_NUMBER() OVER(ORDER BY Start_Date),
    Start_Date) AS repeat_sq
    FROM
    Projects
), ProjectDates AS(
    SELECT
    MIN(Start_Date) AS Project_Start,
    MAX(End_Date) AS Project_End
    FROM
    ProjectGroups
    GROUP BY
    repeat_sq 
)
SELECT * 
FROM ProjectDates
ORDER BY DATEDIFF(DAY,Project_Start,Project_End),
         Project_Start

go
