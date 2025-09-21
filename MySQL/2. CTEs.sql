-- CTEs common table expression, we use 'with' to define CTEs


with cte_example (gender, sum_salary, min_salary, max_salary, count_salary) as
(
select gender, avg(salary) avgsal, max(salary) maxsal, min(salary) minsal, count(salary) countsal
from employee_demographics dem
join employee_salary sal
	on dem.employee_id=sal.employee_id
group by gender
)
select *
from cte_example
;
 
with cte_example as
(
select employee_id, gender, birth_date
from employee_demographics 
where birth_date> '1985-01-01'
),
cte_example2 as
(
select *
from employee_salary
where salary>50000
)
select *
from cte_example
join cte_example2
	on cte_example.employee_id=cte_example2.employee_id
;


-- this is subquey for comparision
select avg(avgsal)
from (select gender, avg(salary) avgsal, max(salary) maxsal, min(salary) minsal, count(salary) countsal
from employee_demographics dem
join employee_salary sal
	on dem.employee_id=sal.employee_id
group by gender
) example_subquery
;