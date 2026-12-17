# Write your MySQL query statement below
select activity_date as day, count(distinct user_id) as active_users
from Activity a
where DATEDIFF('2019-07-27',activity_date) between 0 and 29 AND activity_type in ('open_session','end_session','scroll_down','send_message')
group by activity_date