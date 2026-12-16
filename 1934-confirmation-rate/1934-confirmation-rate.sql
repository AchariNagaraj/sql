# Write your MySQL query statement below

with Totcount as ( #get total count of confirmatins for each user
    select a.user_id ,count(b.action) as total_count
    from Signups a
    left join Confirmations b
    on a.user_id=b.user_id 
    group by a.user_id
),
    Confcount as ( 
    select user_id,count(action)as conf_count
    from Confirmations
    where action='confirmed'
    group by user_id

)
select e.user_id, if(conf_count is null, 0.00,round(conf_count/total_count,2))as confirmation_rate
from Totcount e
left join Confcount f
on e.user_id=f.user_id





