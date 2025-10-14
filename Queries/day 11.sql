use online_food_del;

-- 1.customer signups category

select customer_id,customer_name,year(signup_date) as signup_year,
case 
when year(signup_date)<2024 then "Early Bird"
when year(signup_date)=2024 then "Regular"
when year(signup_date)>2024 then "New"
else "not a category"
end as signup_category from customers;







-- 2. customers with maximum orders

create view cust_with_max_orders as
select c.customer_id,c.customer_name,count(o.order_id) as num_of_orders
from customers c join orders o on c.customer_id=o.customer_id
group by  c.customer_id,c.customer_name
having count(o.order_id)=(select max(order_count) from (
select count(o2.order_id) as order_count
from customers c2
join orders o2 on c2.customer_id = o2.customer_id
group by c2.customer_id) as subquery);
select* from cust_with_max_orders;

(or)
select c.customer_id,c.customer_name,count(o.order_id) as num_of_orders
from customers c join orders o on c.customer_id=o.customer_id
group by  c.customer_id,c.customer_name
order by num_of_orders desc
limit 1;




-- 3.menu items priced above global average

delimiter //
create procedure MItemsPricedAboveglobalAvg()
begin
select item_id,item_name from menu_item
where price>(select avg(price) from menu_item)
group by item_id,item_name;
end //
delimiter ;

call MItemsPricedAboveglobalAvg();



-- 4.restaurants with more items than avg


with rest_with_more_items_than_avg_items as
(select r.restaurant_id,r.rest_name,count(m.item_id) as num_of_items
from restaurants r join menu_item m on r.restaurant_id=m.restaurant_id
group by r.restaurant_id,r.rest_name)

select re.restaurant_id,re.rest_name,num_of_items from rest_with_more_items_than_avg_items re
where num_of_items > (select avg(num_of_items) from rest_with_more_items_than_avg_items);


-- 5.monthly order summary

with monthly_orders as
(select 
year(order_date) as year_of_order, 
month(order_date) as month,
monthname(order_date) as monthname,
count(order_id) as num_of_orders
 from orders group by year(order_date),month(order_date),monthname(order_date))

select m.monthname,m.num_of_orders from monthly_orders m
where num_of_orders>50
order by m.year_of_order,m.month ;





