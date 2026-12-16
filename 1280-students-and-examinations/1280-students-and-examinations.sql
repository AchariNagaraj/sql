# Write your MySQL query statement below

with allsubs as (
    select *
from Students a
cross join Subjects b
)

select c.student_id,c.student_name,c.subject_name,count(d.subject_name) as attended_exams
from allsubs c
left join Examinations d
on c.student_id=d.student_id and c.subject_name=d.subject_name
group by c.student_id,c.student_name,c.subject_name
order by c.student_id,c.subject_name;



