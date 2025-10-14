use online_food_del;

-- 1. restaurants in a specific city

delimiter //
create procedure RestaurantsinCity(in city_name varchar(10))
begin
select restaurant_id,rest_name,city from restaurants 
where city=city_name;
end //
delimiter ;


call RestaurantsinCity("chennai");




-- 2. revenue between 2 dates

delimiter //
create procedure revbtw2dates(in p_start_date date ,in p_end_date Date )
begin
select round(sum(m.price*od.quantity),2) as total_revenue from
menu_item m join order_details od on m.item_id=od.item_id
join orders o on od.order_id=o.order_id
where o.order_date between p_start_date and p_end_date;
end //
delimiter ;

call revbtw2dates('2023-06-23','2023-11-05');


-- 3. top n customers by orders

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



-- 4.orders for a specific restaurant

delimiter //
create procedure ordersforspecificrest(in rest_id int)
begin
select * from orders
where restaurant_id=rest_id;
end //
delimiter ;


call ordersforspecificrest(8);





-- 5.first order date for each customer

delimiter //
create procedure 1stORDdateforCUST()
begin
select c.customer_id,min(o.order_date) as first_order
from customers c join orders o on
c.customer_id=o.customer_id
group by c.customer_id
order by c.customer_id asc;
end //
delimiter ;


call 1stORDdateforCUST();
