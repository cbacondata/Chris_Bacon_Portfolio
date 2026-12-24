# US Household income data cleaing


SELECT * FROM us_project.us_household_income;

SELECT * FROM us_project.us_household_income_statistics;

Alter table us_project.us_household_income_statistics rename column `ï»¿id` to `id`;

SELECT * 
FROM us_project.us_household_income;

SELECT * 
FROM us_project.us_household_income_statistics;

#finding duplicates

SELECT id, COUNT(id)
FROM us_project.us_household_income
GROUP BY id
HAVING COUNT(id) > 1
;

#remove duplicates

SELECT *
FROM (
SElect row_id,
id,
ROW_NUMBER() Over(partition by id order by id) row_num
From us_project.us_household_income
) duplicates
where row_num > 1;

Delete from us_household_income
where row_id IN (
	SELECT row_id
	FROM (
		SElect row_id,
		id,
		ROW_NUMBER() Over(partition by id order by id) row_num
		From us_project.us_household_income
		) duplicates
	where row_num > 1);


#correct state name not capitalized    
SELECT * 
FROM us_project.us_household_income;

SELECT DISTINCT State_Name
FROM us_project.us_household_income
Order BY 1;

update us_project.us_household_income
SET state_name = 'Alabama'
Where state_name = 'alabama';


Update us_household_income
set place = 'Autaugaville'
where county = 'Autauga County'
And city = 'vinemont';


update us_household_income
set type = 'Borough'
where type = 'Boroughs';



# anlayzing data

SELECT * 
FROM us_project.us_household_income;

SELECT * 
FROM us_project.us_household_income_statistics;

#looking at area land and water

SELECT State_Name, SUM(Aland), SUM(Awater)
FROM us_project.us_household_income
GROUP BY State_Name
ORDER BY SUM(Aland) desc
Limit 10
;

SELECT State_Name, SUM(Aland), SUM(Awater)
FROM us_project.us_household_income
GROUP BY State_Name
ORDER BY SUM(Awater) desc
Limit 10
;

# comaring the two tables

SELECT * 
FROM us_project.us_household_income;

SELECT * 
FROM us_project.us_household_income_statistics;


SELECT * 
FROM us_project.us_household_income u
INNER JOIN us_project.us_household_income_statistics us 
	ON u.id = us.id  
WHERE Mean <> 0
;

SELECT * 
FROM us_project.us_household_income u
INNER JOIN us_project.us_household_income_statistics us 
	ON u.id = us.id  
WHERE Mean <> 0
;

SELECT u.State_Name, round(AVG(mean),1), round(AVG(median),1)
FROM us_project.us_household_income u
INNER JOIN us_project.us_household_income_statistics us 
	ON u.id = us.id  
WHERE Mean <> 0
group BY u.State_Name
order by 3 desc
limit 10
;

SELECT type, count(type),round(AVG(mean),1), round(AVG(median),1)
FROM us_project.us_household_income u
INNER JOIN us_project.us_household_income_statistics us 
	ON u.id = us.id  
WHERE Mean <> 0
group BY type
having count(type) > 100
order by 4 desc
limit 20
;

#looking at salaries at city level

SELECT u.State_Name, City, ROUND(AVG(Mean),1), ROUND(AVG(Median),1)
FROM us_project.us_household_income u
INNER JOIN us_project.us_household_income_statistics us 
	ON u.id = us.id  
Group By u.State_Name, City
order by ROUND(AVG(Mean),1)desc
;

SELECT * 
FROM us_project.us_household_income;

SELECT * 
FROM us_project.us_household_income_statistics;
