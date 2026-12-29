# Write your MySQL query statement below
-- with sort as(
--     select *,
--     RANK() over(
--         partition by product_id
--         order by year asc
--     ) as rnk
--     from Sales
-- )

-- select product_id,
--     year as first_year,
--     quantity,
--     price
-- from sort
-- where rnk=1

#second type of query
SELECT
    product_id,
    year as first_year,
    quantity,
    price
from Sales
where (product_id,year) in (
    select product_id,MIN(year)
    from sales
    group by product_id
)