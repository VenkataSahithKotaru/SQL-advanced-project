use online_food_del;


-- 1.Restaurant size category


select r.restaurant_id,r.rest_name,count(m.item_id) as num_of_items,
case 
when count(m.item_id)<5 then "Small"
when count(m.item_id) between 5 and 10 then "Medium"
when count(m.item_id)>10 then "Large"
else "NaN"
end as Category
from restaurants r join menu_item m on r.restaurant_id=m.restaurant_id
group by  r.restaurant_id,r.rest_name;




-- 2.orders per customer with rank

with orders_per_customer as
(select c.customer_id,c.customer_name,count(o.order_id) as num_of_orders
from customers c join orders o on c.customer_id=o.customer_id
group by  c.customer_id,c.customer_name)

select customer_id,customer_name,num_of_orders,rank() over 
(order by num_of_orders desc ) as ranking from orders_per_customer
order by ranking,customer_id desc;



-- 3.store top 3 restaurants 


create temporary table top3_restaurants as
select r.restaurant_id,r.rest_name,r.city,
round(sum(m.price*od.quantity),2) as revenue from restaurants r 
join menu_item m on r.restaurant_id=m.restaurant_id
join order_details od on m.item_id=od.item_id
group by r.restaurant_id,r.rest_name,r.city
order by revenue desc
limit 3;

select * from top3_restaurants;






-- 4.state orders last 7 days


CREATE TEMPORARY TABLE store_orders_last7days AS
SELECT COUNT(order_id) AS total_orders
FROM orders
WHERE order_date BETWEEN (
        SELECT MAX(order_date) - INTERVAL 7 DAY 
        FROM orders
    )
    AND (SELECT MAX(order_date) FROM orders);



select* from store_orders_last7days;






-- 5.view for customer_spend


create view customer_spend as
select c.customer_id,c.customer_name,round(sum(m.price*od.quantity),2) as
total_spend from customers c join orders o on c.customer_id=o.customer_id
join order_details od on o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by c.customer_id,c.customer_name;

select* from customer_spend;











