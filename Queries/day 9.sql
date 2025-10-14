use online_food_del;



-- 1.Menu items that never ordered

with never_ordered_items as
(select m.item_id,m.item_name, count(o.order_id) as total_orders_sold from menu_item m left join
 order_details o on m.item_id=o.item_id
group by m.item_name,m.item_id)
select n.item_id,n.item_name,n.total_orders_sold from never_ordered_items n
where total_orders_sold=0; 




-- 2.orders with more than 3 items

with big_orders as
(select o.order_id from orders o)

select b.order_id,sum(od.quantity) as total_quantity from big_orders b
join order_details od on b.order_id=od.order_id
group by b.order_id
having sum(od.quantity)>3;


-- 3.one time customers


with one_time_customers as 
(select c.customer_id,c.customer_name,count(s.order_id) as total_orders
 from customers c join orders s on c.customer_id=s.customer_id
group by c.customer_name,c.customer_id)

select o.customer_name,o.total_orders from one_time_customers o
where o.total_orders=1;



-- 4.restaurant_revenue

with restaurant_revenue as 
(select r.restaurant_id,r.rest_name,round(sum(od.quantity*m.price),2) as revenue,rank() 
over (partition by r.rest_name order by sum(od.quantity*m.price) desc) as revenue_rank
from restaurants r join menu_item m on r.restaurant_id=m.restaurant_id
join order_details od on m.item_id=od.item_id 
group by r.rest_name,r.restaurant_id)

select r.rest_name,r.revenue,rank() over (
        order by revenue desc
    ) as revenue_rank 
from restaurant_revenue r;





-- 5.ordered from rest>3


with unique_restaurants as 
(select c.customer_id,c.customer_name,count(o.restaurant_id) as num_of_rest
from customers c join orders o on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name)

select customer_name,num_of_rest from unique_restaurants
where num_of_rest>3;
