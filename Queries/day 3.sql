use online_food_del;

-- 0.find the customers who placed more orders than the avg no,of orders per customer

select customer_id,customer_name from customers 
where customer_id in (select customer_id from orders group by customer_id
having count(order_id)>(select avg(order_count) from 
(select customer_id,count(order_id) as order_count from orders
group by customer_id)
as customer_orders));



-- 1.top 5 most expensive menu items

select item_id, item_name, price
from menu_item
order by price desc
limit 5;




-- 2. find the restaurant withhighest avg item price

select restaurant_id,rest_name from restaurants 
where restaurant_id=(select restaurant_id from menu_item
group by restaurant_id
order by avg(price) desc
limit 1);


-- 3.find all restauants that have recieved more than the avg num of orders per restaurant

select r.restaurant_id, r.rest_name
from restaurants r
where (
select count(*)
from orders o
where o.restaurant_id = r.restaurant_id
) >
(
select avg(order_count)
from (select restaurant_id, count(*) as order_count
from orders
group by restaurant_id
) t
);


-- 4.list the most frequently ordered menu item and how many times itwas ordered

select m.item_name,count(o.order_id) as order_count
from menu_item m join orders o on m.restaurant_id=o.restaurant_id
group by m.item_name
order by order_count desc;

-- 5.customers with more than 2 total orders

select customer_id,customer_name from customers
where customer_id in (select customer_id from orders
group by customer_id
having count(order_id)>2);


