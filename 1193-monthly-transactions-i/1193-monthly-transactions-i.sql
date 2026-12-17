# Write your MySQL query statement below
select DATE_FORMAT(a.trans_date,'%Y-%m') as month,a.country,
    count(a.id) as trans_count,
    count(b.state) as approved_count,
    sum(a.amount) as trans_total_amount,
    COALESCE(sum(b.amount),0) as approved_total_amount

from Transactions a
left join Transactions b
on a.id=b.id and b.state='approved'
group by month,a.country