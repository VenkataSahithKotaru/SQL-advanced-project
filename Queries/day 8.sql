use online_food_del;


-- 1.top 5 most sold items


with item_city as
(select m.item_id,m.item_name from menu_item m )
select i.item_id,i.item_name,count(o.quantity) as total_quantity
from item_city i join order_details o on i.item_id=o.item_id
group by i.item_id,i.item_name
order by total_quantity desc
limit 5;



-- 2.customers who never ordered

with active_customers as
(select c.customer_id,c.customer_name from customers c)
select a.customer_id,a.customer_name,count(o.order_id) as total_orders
from active_customers a left join orders o on a.customer_id=o.customer_id
group by a.customer_id
having count(o.order_id)=0;







-- 3.active customer list


with active_customers as
(select c.customer_id,c.customer_name from customers c)
select a.customer_id,a.customer_name,count(o.order_id) as total_orders
from active_customers a join orders o on a.customer_id=o.customer_id
group by a.customer_id
having count(o.order_id)>=1
order by total_orders desc ;



-- 4.items sold per day

with day_items as 
(select o.order_id,o.order_date,dayname(o.order_date) as day,
count(o.order_id) as total_orders from orders o 
group by o.order_id,o.order_id)
select d.order_date,d.day,count(od.item_id) as items_sold from 
day_items d join order_details od on d.order_id=od.order_id
group by d.day,d.order_date;




-- 5.average item price per restaurant


with avg_price as
(select r.restaurant_id,r.rest_name from restaurants r)
select a.restaurant_id,round(avg(m.price),2) as avg_item_price from 
avg_price a join menu_item m on a.restaurant_id=m.restaurant_id
group by a.restaurant_id;