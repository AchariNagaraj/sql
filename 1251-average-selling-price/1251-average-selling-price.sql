# Write your MySQL query statement below


with totcount as (
    select a.product_id,sum(b.units) as total_units
    from Prices a
    left join UnitsSold b
    on a.product_id=b.product_id and b.purchase_date between a.start_date and a.end_date
    group by a.product_id
),
    totsum as (
    select a.product_id,sum(COALESCE(price,0)*COALESCE(units,0)) as sumofunits
    from Prices a
    left join UnitsSold b
    on a.product_id=b.product_id and b.purchase_date between a.start_date and a.end_date
    group by a.product_id
)
select a.product_id,if(total_units=0 or sumofunits=0,0,round(sumofunits/total_units,2)) as average_price
from totsum a
join totcount b
on a.product_id = b.product_id
group by a.product_id



