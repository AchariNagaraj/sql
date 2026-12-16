# Write your MySQL query statement below
select name
from(
    select m.id,m.name,count(*)
    from Employee m
    join Employee e
    on m.id=e.managerId
    group by m.id,m.name
    having count(*)>=5
) as derived_table
