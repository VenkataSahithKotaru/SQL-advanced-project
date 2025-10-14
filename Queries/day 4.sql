use online_food_del;


-- 1.Assign a serial number to all orders

select * from
(select row_number() over (order by order_date desc)
 as r_n,order_id,order_date,customer_id
from orders) as result;







-- 2.get first item in the menu per restaurant


select * from
(select item_id,restaurant_id,item_name,price,row_number() over
(partition by restaurant_id order by item_id asc) as first_item
from menu_item) as result
where first_item=1;



-- 3.total num of orders each customer placed



select customer_id,order_id,count(order_id) over (partition by customer_id)
as total_orders from orders;




-- 4.restaurant with highesst price menu item,1 per restaurant



select restaurant_id,item_name,max(price) over (partition by restaurant_id)
as highest_pice from menu_item;







-- 5.average price of items for each restaurant

select restaurant_id,item_id,item_name,price,avg(price) over 
(partition by restaurant_id)
as rest_avg_price,
case
when price>avg(price) over (partition by restaurant_id) then "above average"
when price<avg(price)over (partition by restaurant_id) then "below average"
else "both are equal"
end as comparing_result from menu_item;