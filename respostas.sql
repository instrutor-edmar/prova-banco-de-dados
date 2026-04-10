
SELECT * FROM harry_potter WHERE blood_status = 'half_bood'
SELECT * FROM harry_potter
SELECT * FROM harry_potter WHERE house = 'Gryffindor'

--agrupamento
SELECT
    house,
    COUNT(*) AS total
FROM harry_potter
WHERE house IS NOT NULL
  AND blood_status IN ('Muggle-born', 'Half-blood', 'Muggle-born or Half-blood')
GROUP BY house
ORDER BY total DESC, house
LIMIT 4;


SELECT house,
    COUNT(*) AS total
FROM harry_potter
WHERE house IS NOT NULL
  AND blood_status IS NOT NULL
  AND blood_status = 'Pure-blood'
GROUP BY house
ORDER BY total ASC, house
LIMIT 1;

SELECT 
    COUNT (*) AS total_weasley

FROM harry_potter
WHERE name ILIKE '%Weasley%';

SELECT
    COUNT (*) AS total_weasley
FROM harry_potter
WHERE name ILIKE '%weasley'
AND hair_colour NOT ILIKE 'red';

SELECT
    patronus,
    COUNT(*) AS total
FROM harry_potter
WHERE patronus IS NOT NULL
  AND patronus NOT ILIKE 'Unknown'
  AND patronus NOT ILIKE 'Non-corporeal'
  AND patronus NOT ILIKE 'None'
GROUP BY patronus
HAVING COUNT(*) > 1
ORDER BY total DESC
LIMIT 3;

SELECT
    split_part(name, ' ', 2) AS sobrenome,
    name,
    species
FROM harry_potter
WHERE split_part(name, ' ', 2) IN (
    SELECT DISTINCT house
    FROM harry_potter
    WHERE house IS NOT NULL
)
  AND species NOT ILIKE 'Ghost'
ORDER BY sobrenome, name;

SELECT
    name
FROM harry_potter
WHERE house IS NOT NULL
  AND house NOT ILIKE 'Slytherin'
  AND (
      loyalty ILIKE '%Lord Voldemort%'
      OR loyalty ILIKE '%Death Eaters%'
  )
ORDER BY name;

SELECT
    name
FROM harry_potter
WHERE gender ILIKE 'Male'
  AND birth ILIKE '%1980%'
  AND birth ILIKE '%July%'
  AND (
      birth ILIKE '%29%'
      OR birth ILIKE '%30%'
      OR birth ILIKE '%31%'
  )
ORDER BY name;

SELECT
    name
FROM harry_potter
WHERE birth ILIKE '%September%'
  AND death IS NULL
  AND loyalty IS NOT NULL
  AND patronus NOT IN ('Unknown', 'Non-corporeal')
  AND house IS NOT NULL
  AND gender ILIKE 'Female'
  AND name NOT IN (
      SELECT
          name
      FROM harry_potter
      WHERE house IS NOT NULL
        AND house NOT ILIKE 'Slytherin'
        AND (
            loyalty ILIKE '%Lord Voldemort%'
            OR loyalty ILIKE '%Death Eaters%'
        )
  )
ORDER BY name;

SELECT DISTINCT
    skill
FROM (
    SELECT
        unnest(string_to_array(skills, ' | ')) AS skill
    FROM harry_potter
    WHERE skills IS NOT NULL
) AS s
WHERE skill IN ('Seeker', 'Beater', 'Chaser', 'Keeper')
ORDER BY skill;

SELECT
    skill,
    COUNT(DISTINCT name) AS total_players
FROM (
    SELECT
        name,
        unnest(string_to_array(skills, ' | ')) AS skill
    FROM harry_potter
    WHERE skills IS NOT NULL
) AS s
WHERE skill IN ('Seeker', 'Beater', 'Chaser', 'Keeper')
GROUP BY skill
ORDER BY total_players DESC, skill;