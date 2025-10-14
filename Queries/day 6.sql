use online_food_del;


-- 1.avg_spend_per_order

create view avg_spend_per_order as
select o.order_id,o.customer_id,round(avg(od.quantity*m.price),2) as total_spend
from orders o join order_details od on
o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by o.order_id,o.customer_id;

-- customers with highest avg spend>1000

select * from avg_spend_per_order
where total_spend>1000
order by total_spend desc;



-- 2. restaurant_performance

create view restaurant_performance as
select r.restaurant_id,r.rest_name,count(o.order_id) 
as total_orders,round(sum(od.quantity*m.price),2) as revenue
from restaurants r join orders o on r.restaurant_id=o.restaurant_id
join order_details od on o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by r.restaurant_id,r.rest_name;

-- 10 restaurants with least total_orders

select * from restaurant_performance
order by total_orders asc
limit 10;


-- 3.city_customer_spending

create view city_customer_spending as
select c.city,round(sum(od.quantity*m.price),2) as total_customers_spent
from customers c join orders o on c.customer_id=o.customer_id
join order_details od on o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by c.city;

-- 5  cities with least spent
select * from city_customer_spending
order by total_customers_spent asc
limit 5;


-- 4.top_high_value_orders 

create view Top_high_value_orders as
select o.order_id,c.customer_name,o.order_date,
round(sum(od.quantity*m.price),2) as total_order_value
from orders o join customers c on o.customer_id=c.customer_id
join order_details od on o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by o.order_id,c.customer_name,o.order_date ;

-- 5 customers with highest order_value
select * from Top_high_value_orders
order by total_order_value desc
limit 5;


-- 5.customers_without_orders

create view customers_without_orders as
select c.customer_id,c.customer_name,c.email,c.city,c.signup_date
from customers c left join orders o on c.customer_id=o.customer_id
group by  c.customer_id,c.customer_name,c.email,c.city,c.signup_date
having count(o.order_id)=0;

-- customers who did'nt placed orders in hyderabad 

select  * from customers_without_orders
where city="Hyderabad" or city="chennai" ;



