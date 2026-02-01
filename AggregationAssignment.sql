use world;

select * from city;
select * from country;
select * from countrylanguage;

-- Question 1 : Count how many cities are there in each country?
select co.Name as Country_Name, count(CountryCode) as No_of_cities
from city as ci inner join country as co
on ci.CountryCode = co.Code
group by CountryCode
order by No_of_cities desc;


-- Question 2 : Display all continents having more than 30 countries.
select Continent, count(Name) as no_of_countries
from country
group by Continent
having count(Name) > 30
order by count(Name) desc;


-- Question 3 : List regions whose total population exceeds 200 million.
select Region, sum(Population) as Total_Population
from country
group by Region
having sum(Population) > 200000000
order by sum(Population) desc;


-- Question 4 : Find the top 5 continents by average GNP per country.
select Continent, avg(GNP) as AverageGNP, count(Name) as No_of_countries
from country
where GNP > 0
group by Continent
order by avg(GNP) desc
limit 5;


-- Question 5 : Find the total number of official languages spoken in each continent.
select co.Continent, count(distinct cl.Language) as No_of_Official_Languages
from country as co
inner join countrylanguage as cl
on co.Code = cl.CountryCode
where cl.IsOfficial = 'T'
group by co.Continent
order by No_of_Official_Languages desc;


-- Question 6 : Find the maximum and minimum GNP for each continent.
select Continent, max(GNP) as Max_GNP, min(GNP) as Min_GNP
from country
where GNP > 0
group by Continent
order by max(GNP) desc;


-- Question 7 : Find the country with the highest average city population.
select co.Name as CountryName, avg(ci.Population) as AverageCityPopulation
from city as ci inner join country as co
on ci.CountryCode = co.Code
group by ci.CountryCode
order by AverageCityPopulation desc
limit 1;


-- Question 8 : List continents where the average city population is greater than 200,000.
select co.Continent, avg(ci.Population) as AverageCityPopulation
from city as ci inner join country as co
on ci.CountryCode = co.Code
group by co.Continent
having avg(ci.Population) > 200000
order by AverageCityPopulation desc;


-- Question 9 : Find the total population and average life expectancy for each continent, 
-- ordered by average life expectancy descending.
select Continent, sum(Population) as TotalPopulation, avg(LifeExpectancy) as AverageLifeExpectancy
from country
group by Continent
order by AverageLifeExpectancy desc;


-- Question 10 : Find the top 3 continents with the highest average life expectancy, 
-- but only include those where the total population is over 200 million
select Continent, avg(LifeExpectancy) as AverageLifeExpectancy, sum(Population) as TotalPopulation
from country
group by Continent
having sum(Population) > 200000000
order by AverageLifeExpectancy desc
limit 3;
