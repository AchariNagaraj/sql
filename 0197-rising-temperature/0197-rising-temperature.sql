# Write your MySQL query statement below
select b.id
from Weather a 
join Weather b
on a.recordDate=b.recordDate - INTERVAL 1 DAY
where b.temperature > a.temperature