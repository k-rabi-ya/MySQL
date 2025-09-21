-- Triggers And Events

select *
from employee_demographics;

select *
from employee_salary;

DELIMITER $$
CREATE TRIGGER employee_trigger
	AFTER INSERT ON employee_salary
    FOR EACH ROW
BEGIN
	INSERT INTO employee_demographics(employee_id, first_name, last_name)
    VALUES (NEW.employee_id, new.first_name, new.last_name);
END $$
DELIMITER ;

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES(13, 'Jean','Seb', 'CEO', 1000000, null);

-- Events

select *
from employee_demographics;

DELIMITER $$
create event delete_retirees
on schedule every 30 second
do
begin
	DELETE
	from employee_demographics
	where age>=60;
end $$
DELIMITER ;

-- incase event didnt work, run this below and swtich on event
SHOW VARIABLES LIKE 'event%';