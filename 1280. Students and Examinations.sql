select stud.student_id, stud.student_name, sub.subject_name, 
count(e.subject_name) as attended_exams
from students stud
cross join subjects sub
left join examinations e
on e.student_id = stud.student_id
and e.subject_name = sub.subject_name
group by stud.student_id, sub.subject_name
order by stud.student_id, sub.subject_name