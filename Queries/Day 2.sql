use online_food_del;

-- 1.tag customers based on city(mum,delhi-metro customer,else-non metro customer)

select customer_id,customer_name,city,
case
when city in ("Mumbai","Delhi") then "metro Customer"
else "non metro customer"
 end as city_type from customers;
 
 
 -- 2.count orders placed by metro vs non metro cities
 
 select
 case
 when c.city in ("Delhi","Mumbai") then "metro customer"
 else "non metro customer"
  
  end
  as city_type,count(*) as total_orders
  from orders o 
  join customers c on o.customer_id=c.customer_id
  group by 
 case
 when c.city in ("Delhi","Mumbai") then "metro customer"
 else "non metro customer"
  end;
  
  
  -- 3.high vs llow value orders(based on totalprice)
  
  select o.order_id,round(sum(m.price*od.quantity),2) as total_value,
  case
  when sum(m.price*od.quantity)>1000 then "high value"
  else "low value"
    end 
as order_category from orders o join 
	order_details od on o.order_id=od.order_id
    join menu_item m on od.item_id=m.item_id
    
    group by o.order_id; 
    
    -- 1.conditional count-how many high value orders (above 500) and low value orders(below 500)
    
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


-- 2.categorize restaurants based on year of registration as an old or new partner(before 2025 as old)

select rest_name,year(reg_date) as date_of_reg,
case
when year(reg_date)< 2025 then "old partner"
else "new partner"
 end
as partner_type from restaurants;








-- 3.tageach item as premium(price>500),standard(201 to 501)or economy(price <=200) based on price

select item_name,price,
case
 when price<=200 then "economy"
 when price between 201 and 501 then "standard"
 when price >500 then "premium"
 else "no category"
 end as item_quality 
from menu_item;


-- 4.reward tier to customers based on num of orders placed (>=10-gold,betw 5 and 9-silver,<9-bronze)

select c.customer_id,c.customer_name,count(o.order_id) as num_of_orders,
case
when count(o.order_id) >=10 then "Gold"
when count(o.order_id) between 5 and 9 then "Silver"
when count(o.order_id) <5 then "bronze"
else "no reward"
end as reward_type
from customers c join orders o on c.customer_id=o.customer_id
group by c.customer_id;






-- 5. classify customers as active-in 2025,moderate-2024,else-inactive based on signup year
 
 select customer_name,year(signup_date) as signup_date,
 case
 when year(signup_date)=2025 then "Active customer"
 when year(signup_date)=2024 then "Moderate customer"
 else "Inactive customer"
 end as customer_type from customers;
 
 
 
 
 