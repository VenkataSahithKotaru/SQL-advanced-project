use online_food_del;

-- 1. get the top5 customers based on total ordrsplaced

select cu.customer_id,cu.customer_name,count(o.order_id) 
as total_orders_placed
from customers cu join orders o
on cu.customer_id=o.customer_id
group by cu.customer_id,cu.customer_name
order by total_orders_placed desc
limit 5;



-- 2.show total amount spent by each customer

select cu.customer_name,cu.customer_id, round(sum(od.quantity*m.price),2) as total_spent
from customers cu join orders o on cu.customer_id=o.customer_id
join order_details od on  o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by cu.customer_name,cu.customer_id
order by total_spent desc;



-- 3.which restaurant has servd a hghest num of unique cusomers

select re.restaurant_id,re.rest_name,count(distinct o.order_id) as unique_customers
from restaurants re join orders o on re.restaurant_id=o.restaurant_id
group by re.restaurant_id,re.rest_name
order by unique_customers desc
limit 1; 




-- 4.find top  3 most frequently ordered items

select m.item_id,m.item_name,count(distinct o.order_id) as most_orders from
menu_item m join order_details o on m.item_id=o.item_id
group by m.item_id,m.item_name
order by most_orders desc
limit 3;




-- 5. get list of customers who have placed more than 3 orders

select c.customer_name,c.customer_id,count( distinct o.order_id) as num_of_orders
from customers c join orders o on c.customer_id=o.customer_id
group by c.customer_name,c.customer_id
having count(distinct o.order_id)>3
order by num_of_orders desc;





-- 6.find avg quantity per order per restaurant

select avg(od.quantity) as avg_quantity,od.order_id,re.rest_name
from order_details od join orders o on od.order_id=o.order_id
join restaurants re on o.restaurant_id=re.restaurant_id
group by od.order_id,re.rest_name
order by avg_quantity ;




-- 7.list customers and the restaurants they've ordered from more than once

select cu.customer_name,re.rest_name,count(distinct o.order_id) as num_of_orders
from customers cu join orders o on cu.customer_id=o.customer_id
join restaurants re on o.restaurant_id=re.restaurant_id
group by cu.customer_name,re.rest_name
having num_of_orders>1
order by num_of_orders desc;





-- 8.idetify the top3 revenue generating restaurants

select re.rest_name,round(sum(m.price*od.quantity),2) as revenue
from order_details od join menu_item m on od.item_id=m.item_id
join restaurants re on m.restaurant_id=re.restaurant_id
group by re.rest_name
order by revenue desc
limit 3;