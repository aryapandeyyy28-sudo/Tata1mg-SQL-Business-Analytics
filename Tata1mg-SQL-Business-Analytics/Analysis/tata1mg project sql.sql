use tata1mg_db;
#total_orders,Delivered_orders,revenue and AOV of oct2026
select*from orders;
select count(order_id)as total_orders from orders
where year(order_datetime)=2026 and month(order_datetime)=10 ;
select count(order_id) as delivered_orders from orders where order_status='Delivered'
 and year(order_datetime)=2026 and month(order_datetime)=10 ;
select sum(order_value) as revenue from orders where order_status='Delivered'
 and year(order_datetime)=2026 and month(order_datetime)=10 ;
select round(sum(order_value)/count(order_id)) as AOV from orders 
 where year(order_datetime)=2026 and month(order_datetime)=10 ;
 
 
 
 
 #Q2.List top 10 cities by number of orders with each city's % share of all orders
 select  city_name,
  count(o.order_id) AS total_orders,
   round(
        count(o.order_id) * 100.0 /
        (select count(*) from orders),
        2
    ) AS percentage_share
 from cities as c
 join customers as k 
 on c.city_id=k.city_id
 join orders as o
 on k.customer_id=o.customer_id
 group by c.city_name
 order by total_orders desc limit 10;
 
 #Que 3 for each express cities find the percentage of express orders delivered after 60 mins
 
 select* from orders;
 select* from cities;

select c.city_name,
count(o.order_id) as total_express_orders,
     round(
        sum(case
            when timestampdiff(minute, o.order_datetime, o.delivered_datetime) > 60
            then 1
            else 0
        end) * 100.0 / count(o.order_id),
        2
    ) as percentage_share
 from cities as c 
 join customers as k
 on c.city_id =k.city_id
 join orders as o
 on k.customer_id=o.customer_id
 where o.delivery_type='Express'
 group by c.city_name;
 
 
 #Que 4 Compare fever and cold sales in Sep-Oct 2026 with sep-oct 2025 by region with YoY growth%
 with cte1 as (
    select
        cities.city_name,
        orders.order_datetime,
        orders.order_value as sales
    from cities
    join customers using(city_id)
    join orders using(customer_id)
    join order_items using(order_id)
    join products using(product_id)
    where products.category = 'Fever & Cold'
    and order_items.item_status = 'fulfilled'
),

cte2025 as (
    select
        city_name,
        sum(sales) as sales_25
    from cte1
    where order_datetime >= '2025-09-01'
    and order_datetime < '2025-11-01'
    group by city_name
),

cte2026 as (
    select
        city_name,
        sum(sales) as sales_26
    from cte1
    where order_datetime >= '2026-09-01'
    and order_datetime < '2026-11-01'
    group by city_name
)

select
    cte2025.city_name,
    cte2025.sales_25,
    cte2026.sales_26,

    round(
        (cte2026.sales_26 - cte2025.sales_25)
        * 100.0 / cte2025.sales_25,
        2
    ) as yoy_growth_percentage

from cte2025
join cte2026
using(city_name);