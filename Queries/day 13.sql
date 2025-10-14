use online_food_del;

-- 1.find top  3 most frequently ordered items

select m.item_name,count(distinct o.order_id) as most_orders from
menu_item m join order_details o on m.item_id=o.item_id
group by m.item_name
order by most_orders desc
limit 3;



-- 2.conditional count-how many high value orders (above 500) and low value orders(below 500)
    
select order_type, count(*) as order_count
from (select 
case
when round(sum(m.price * od.quantity), 2) > 500 then 'high value'
else 'low value'
end as order_type
from menu_item m
join order_details od on m.item_id = od.item_id
join orders o on od.order_id = o.order_id
group by od.order_id
) t
group by order_type;



-- 3. 10 restaurants that servd a highest num of unique customers

select re.rest_name,count(distinct o.order_id) as unique_customers
from restaurants re join orders o on re.restaurant_id=o.restaurant_id
group by re.restaurant_id,re.rest_name
order by unique_customers desc
limit 10; 




-- 4. restaurant_performance

create view restaurant_performance as
select r.restaurant_id,r.rest_name,count(o.order_id) 
as total_orders,round(sum(od.quantity*m.price),2) as revenue
from restaurants r join orders o on r.restaurant_id=o.restaurant_id
join order_details od on o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by r.restaurant_id,r.rest_name;

-- 10 restaurants with least total_orders

select rest_name,total_orders from restaurant_performance
order by total_orders asc
limit 10;


-- 5.top_high_value_orders 

create view Top_high_value_orders as
select o.order_id,c.customer_name,o.order_date,
round(sum(od.quantity*m.price),2) as total_order_value
from orders o join customers c on o.customer_id=c.customer_id
join order_details od on o.order_id=od.order_id
join menu_item m on od.item_id=m.item_id
group by o.order_id,c.customer_name,o.order_date ;

-- 7 customers with highest order_value
select customer_name,total_order_value  from Top_high_value_orders
order by total_order_value desc
limit 7;



-- 6.items sold per day

with day_items as 
(select o.order_id,o.order_date,dayname(o.order_date) as Day,
count(o.order_id) as total_orders from orders o 
group by o.order_id,o.order_id)
select d.Day,count(od.item_id) as items_sold from 
day_items d join order_details od on d.order_id=od.order_id
group by d.Day
order by items_sold desc; 



-- 7.top n customers by orders

delimiter //
create procedure topNcustbyorders(in limit_num int(4))
begin
select c.customer_name,count(o.order_id) as total_orders from
customers c join orders o on
c.customer_id=o.customer_id
group by c.customer_name
order by total_orders desc
limit limit_num;
end //
delimiter ;


call topNcustbyorders(6);



-- 8.monthly order summary

with monthly_orders as
(select  
month(order_date) as month,
monthname(order_date) as monthname,
count(order_id) as num_of_orders
 from orders group by month(order_date),monthname(order_date))

select m.monthname,m.num_of_orders from monthly_orders m
order by m.month ;


-- 9.customer signups category

with customer_category as
(select customer_id,customer_name,year(signup_date) as signup_year,
case 
when year(signup_date)<2024 then "Early Bird"
when year(signup_date)=2024 then "Regular"
when year(signup_date)>2024 then "New"
else "not a category"
end 
as signup_category 
from customers)

select si.signup_category,count(si.signup_category) as num_of_customers
from customer_category si
group by si.signup_category;




-- 10.rank restaurants by total revenue

select rest_name,revenue,rank()
 over (partition by city order by revenue) as ranking from
(select r.restaurant_id,r.rest_name,r.city,round(sum(m.price*od.quantity),2) as revenue
from restaurants r join menu_item m on r.restaurant_id=m.restaurant_id
join order_details od on m.item_id=od.item_id
group by r.restaurant_id,r.rest_name)p
order by ranking asc;