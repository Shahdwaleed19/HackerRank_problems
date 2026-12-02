SET NOCOUNT ON;

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
SELECT TOP 1
   city,len(city) 
FROM 
    station
ORDER BY
    len(city),city
    
SELECT TOP 1
   city,len(city) 
FROM
    station
ORDER BY
    len(city)desc,city

go
