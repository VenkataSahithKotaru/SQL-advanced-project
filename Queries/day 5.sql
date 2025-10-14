use online_food_del;

-- 1.pevious order date for each customer

select customer_id,order_id,order_date,lag(order_date)
over (partition by customer_id order by order_id) as prev_ord_date
from orders;


-- 2.Next order date for each customer

select customer_id,order_id,order_date,lead(order_date)
over (partition by customer_id order by order_id) as Next_ord_date
from orders;


-- 3.find cheapest item per restaurant

select restaurant_id,item_id,item_name,cheapest_price from 
(select restaurant_id,item_id,item_name,price,min(price) over 
(partition by restaurant_id order by price asc) as cheapest_price
from menu_item) as resilt
where price=cheapest_price;


-- 4.percentile buckets for customers

select customer_id,customer_name,
city,ntile(5) over (order by signup_date asc) as signup_tier
from customers;





-- 5.rank restaurants by total revenue

select restaurant_id,rest_name,city,revenue,rank()
 over (partition by city order by revenue) as ranking from
(select r.restaurant_id,r.rest_name,r.city,round(sum(m.price*od.quantity),2) as revenue
from restaurants r join menu_item m on r.restaurant_id=m.restaurant_id
join order_details od on m.item_id=od.item_id
group by r.restaurant_id,r.rest_name)p
order by ranking asc;



