
select 
    sum(total_amount) as total_revenue,
    count(*) as total_orders,
    avg(total_amount) as average_order_value
from orders;

select 
    extract(year from order_date) as year,
    sum(total_amount) as total_revenue
from orders
group by extract(year from order_date)
order by year;

select 
    extract(year from order_date) as year,
    sum(total_amount) as total_revenue
from orders
group by extract(year from order_date)
having sum(total_amount) > 50000000
order by year;

select * from orders
order by total_amount desc
limit 5;