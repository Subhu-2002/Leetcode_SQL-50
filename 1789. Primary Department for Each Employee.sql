select e1.employee_id, e1.department_id
from employee e1
join (select employee_id, count(*) as cnt from employee group by employee_id) e2
on e1.employee_id = e2.employee_id
where e2.cnt = 1 
or e1.primary_flag = 'Y'