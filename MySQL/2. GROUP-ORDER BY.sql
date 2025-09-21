-- Group By

SELECT gender, AVG(age), max(age), min(age), count(AGE)
FROM employee_demographics
GROUP BY gender
;

SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary
;

-- ORDER BY

SELECT *
FROM employee_demographics
ORDER BY first_name DESC; -- ASC/DESC

SELECT *
FROM employee_demographics
ORDER BY GENDER, AGE;

-- NOT RECOMMENDED->
SELECT *
FROM employee_demographics
ORDER BY 5, 4;