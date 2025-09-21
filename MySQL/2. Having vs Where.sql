-- Having vs Where
SELECT gender, avg(age)
FROM employee_demographics
GROUP BY GENDER
HAVING avg(AGE)> 40 
;

SELECT occupation, avg(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
group by occupation
HAVING avg(SALARY)>75000
;