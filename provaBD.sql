-- Questão 1 -
SELECT 
House, 
    COUNT(*) AS Total
FROM 
    harry_potter
WHERE 
    Blood_status IN ('Muggle-born', 'Half-blood', 'Muggle-born')
GROUP BY 
    House
ORDER BY 
    Total DESC
LIMIT 4;

-- Questão 2 -
SELECT 
    House, 
    COUNT(*) AS Total
FROM 
    harry_potter
WHERE 
    Blood_status = 'Pure-blood' 
    AND House IS NOT NULL
GROUP BY 
    House
ORDER BY 
    Total ASC
LIMIT 1;

-- Questão 3 -
SELECT COUNT(*) AS Total_Weasleys
FROM harry_potter
WHERE Name LIKE '%Weasley%';

-- Questão 4 -
SELECT Name, Hair_colour
FROM harry_potter
WHERE Name LIKE '%Weasley%' 
  AND Hair_colour <> 'Red';

-- Questão 5 -
SELECT 
    Patronus, 
    COUNT(*) AS Quantidade
FROM harry_potter
WHERE Patronus NOT IN ('Unknown', 'Non-corporeal', 'None') 
  AND Patronus IS NOT NULL
GROUP BY Patronus
HAVING COUNT(*) > 1
ORDER BY Quantidade DESC
LIMIT 3;

-- Questão 6 -
SELECT 
    House AS Sobrenome, 
    REPLACE(Name, ' ' || House, '') AS Nome, 
    Species
FROM harry_potter
WHERE Species <> 'Ghost' 
  AND Name LIKE '%' || House || '%';

-- Questão 7 -
SELECT Name, House
FROM harry_potter
WHERE House <> 'Slytherin'
  AND House IS NOT NULL
  AND Loyalty LIKE '%Lord Voldemort%';

-- Questão 8 -
SELECT Name
FROM harry_potter
WHERE Gender = 'Male'
  AND (Birth LIKE '29 July, 1980%' 
       OR Birth LIKE '30 July, 1980%' 
       OR Birth LIKE '31 July, 1980%');

-- Questão 9 -
SELECT Name
FROM harry_potter
WHERE Birth LIKE '%September%'
  AND Death IS NULL
  AND Gender = 'Female'
  AND House IS NOT NULL
  AND Loyalty IS NOT NULL
  AND Patronus NOT IN ('Unknown', 'Non-corporeal')
  AND Name NOT IN (
      SELECT Name 
      FROM harry_potter 
      WHERE House <> 'Slytherin' 
        AND House IS NOT NULL 
        AND Loyalty LIKE '%Lord Voldemort%'
  );

-- Questão 10 -
SELECT skills FROM (SELECT unnest(string_to_array(skills, ' | ')) AS skills FROM harry_potter
) WHERE skills = 'Seeker' 
   OR skills = 'Beater' 
   OR skills = 'Chaser' 
   OR skills = 'Keeper';

-- Questão extra -
SELECT skills, COUNT(*) AS count
FROM (
    SELECT unnest(string_to_array(skills, ' | ')) AS skills 
    FROM harry_potter
) AS contar
WHERE skills IN ('Seeker', 'Beater', 'Chaser', 'Keeper')
GROUP BY skills
ORDER BY COUNT(*) DESC;