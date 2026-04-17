--Resposta da primeira questão
SELECT house, COUNT(*)
from harry_potter
where blood_status = 'Muggle-born' or blood_status = 'Half-blood'
group by house
order by count(*) desc
limit 4

--Resposta da segunda questão
SELECT house, COUNT(*)
from harry_potter
where blood_status = 'Pure-blood' and house is not null and blood_status is not null
group by house
order by count(*) asc
limit 1

--Resposta da terceira questão
select COUNT(*)
from harry_potter
where name like '%Weasley'

--Resposta da quarta questão
select COUNT(*)
from harry_potter
where name like '%Weasley' and hair_colour <> 'Red'

--Resposta da quinta questão
select patronus, COUNT(*) 
from harry_potter
where patronus <> 'Unknown'
and patronus <> 'Non-corporeal' 
and patronus <> 'None'
group by patronus
order by count(*) desc
limit 3

--Resposta da sexta questão
select name, species
from harry_potter
where name like '%Hufflepuff' 
or name like '%Slytherin' 
or name like '%Gryffindor' 
or name like '%Ravenclaw'
and species <> 'Ghost'

--Resposta da sétima questão
select name, house
from harry_potter
where loyalty like '%Lord Voldemort%'
and house <> 'Slytherin'
and house is not null

--Resposta da oitava questão
select name
from harry_potter
where gender like 'Male'
and birth like '%July, 1980%'

--Resposta da nona questão
select name
from harry_potter
where gender like 'Female'
and birth like '%September%'
and death is null
and patronus  <> 'Unknown'
and patronus  <> 'Non-corporeal'
and loyalty is not null

--Resposta da décima questão
select skills
from harry_potter
where skills in (
    SELECT unnest(string_to_array(skills, ' | ')) AS skills
)
and skills like '%Seeker%'
or skills like '%Beater%'
or skills like '%Chaser%'
or skills like '%Keeper%'