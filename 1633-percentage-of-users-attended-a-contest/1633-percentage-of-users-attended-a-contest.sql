# Write your MySQL query statement below
with countOfUsers as(
    select count(*) as cou
    from Users
)

select contest_id,Round(count(user_id)*100/cou,2) as percentage
from Register 
cross join countOfUsers
group by contest_id
order by percentage desc,contest_id asc;