-- Limit And Aliasing

SELECT *
FROM employee_demographics
order by AGE DESC
LIMIT 2, 1
;
-- Aliasing - change name of column

SELECT gender, avg(age) AS avg_age -- can write as or not write it too
FROM employee_demographics
group by gender
having avg(age) > 40;
