use online_food_del;


-- 1.customer_order_count

create temporary table customer_order_count as
select c.customer_id,c.customer_name,count(o.order_id) as total_num_of_orders
from customers c join orders o on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name;

-- orders>2
select * from customer_order_count
where total_num_of_orders>2
order by total_num_of_orders desc;




-- 2.restaurant_revenue

create temporary table restaurant_revenue as
select r.restaurant_id,r.rest_name,round(sum(m.price*od.quantity),2) as total_revenue
from restaurants r join orders o on r.restaurant_id=o.restaurant_id
join order_details od on o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by r.restaurant_id,r.rest_name;

-- revenue>20000
select* from restaurant_revenue
where total_revenue>20000
order by total_revenue desc;


-- 3.high_value_orders

create temporary table high_value_orders as
select o.order_id,round(sum(m.price*od.quantity),2) as total_value
from orders o join order_details od on o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by o.order_id;

-- value>1000

select * from high_value_orders
where total_value>1000
order by total_value desc;

-- 4.popular_items

create temporary table popular_items as
select m.item_id,m.item_name,count(od.quantity) as total_quantity
from menu_item m join order_details od on m.item_id=od.item_id
group by m.item_id,m.item_name;

-- top 5 items by quantity

select * from popular_items
order by total_quantity desc
limit 5;


-- 5.order_item_counts

create temporary table order_item_counts as
select o.order_id,o.customer_id,count(distinct od.item_id) as num_of_items
from orders o join order_details od on o.order_id=od.order_id
group by o.order_id;

-- item>5

select* from order_item_counts
where num_of_items>5
order by num_of_items desc;