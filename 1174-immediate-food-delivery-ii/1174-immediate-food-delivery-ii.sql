# Write your MySQL query statement below
with ranked_orders as(
    select *,RANK() over(
    partition by customer_id
    order by order_date asc
    ) as rnk
    from Delivery
)

select round(   
    AVG(case when order_date=customer_pref_delivery_date  then 100.0 else 0.0 end)
    ,2)
as immediate_percentage
from ranked_orders
where rnk=1 





