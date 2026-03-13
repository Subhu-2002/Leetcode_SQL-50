select c.customer_id, count(c.visit_id) as 'count_no_trans'
from visits c left join transactions t
on c.visit_id = t.visit_id
where t.visit_id is null
group by c.customer_id
order by count_no_trans