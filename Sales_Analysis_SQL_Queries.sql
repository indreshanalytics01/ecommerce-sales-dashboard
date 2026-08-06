-- Q1: How many users are registered on the platform --
select count(*) from users;

-- Q2:How many orders have been placed on the platform --
select count(*) as Total_orders from orders;

-- Q3: How many product are avaliable on the patform --
select count(*) as total_product from products;

-- Q4: How many order items are recorded in the platform --
select count(*) as total_order from order_items;

-- Q5: How many unique cities do the regostered users belong to --
select count(distinct(city)) from users;

-- Q6: How many male and female users are registered on the paltform--
select Gender, count(*) as Total_gender from users
group by Gender;

-- Q7: How many users registered in each year --
select extract(year from signup_date) as `Year`, count(*)  from users
group by extract(year from signup_date);

-- Q8: Witch city has the highest number of registered users--
select city, count(*) as Total_users from users
group by city order by Total_users desc limit 1;

-- Q9: List the top 10 cities with the highest number of registered users--
select city, count(*) as Total_users from users
group by city order by Total_users desc limit 10;

-- Q10: How many orders were placed in each year--
select extract(year from order_date) as `Year` , count(*) from
orders group by year;

-- Q11: How many orders wrer placed in each month--
select monthname( order_date) as month , count(*) from 
orders group by month;

-- Q12: Which year had the highest number of orders--
select extract(year from order_date) as `Year` , count(*) as total_order
from orders group by year order by total_order desc limit 1;

-- Q13: List the Top 5 Year with the highest number of orders--
select extract(year from order_date) as `Year` , count(*) as total_order
from orders group by year order by total_order desc limit 5;

-- Q14: How many orders were placed on each day of the week--
select dayname(order_date)  as day_Name,count(*) as total_order
from orders group by dayname(order_date);

-- Q15: Witch day of the week has the highest number of orders;
select dayname(order_date) as Week_day, count(*) as Total_order
from orders group by Dayname(order_date) order by Total_order desc limit 1;

-- Q16: How many orders were placed in each quater of the year--
select quarter(order_date) ,count(*) as total_orders 
from orders group by quarter(order_date);

-- Q17: Witch quater had the highest of orders--
select quarter(order_date) ,count(*) as total_orders 
from orders group by quarter(order_date) order by total_orders desc limit 1;

-- Q18: How many orders have been delivered, cancelled, pending and shipped etc--
select order_status, count(*) as total_order from orders
group by order_status;

-- Q19: Witch order status has the highest number of orders--
select order_status, count(*) as total_orders from orders
group by order_status order by total_orders desc limit 1;

-- Q20: How many orders are still pending--
select order_status, count(*) as total_orders from orders
where order_status = 'Processing' ;

-- Q21: How many orders have been cancelled--
select order_status, count(*) as total_orders from orders
where order_status = 'Cancelled' ;

-- Q22: Witch city has placed the highest number of orders--
select u.city, count(o.order_id)  from orders o
left join users u
on u.user_id = o.user_id 
group by u.city order by count(o.order_id) desc limit 1;

-- Q23: List the top 10 cities with the highest number of orders--
select u.city, count(o.order_id)  from orders o
left join users u
on u.user_id = o.user_id 
group by u.city order by count(o.order_id) desc limit 10;

-- Q24: How many users have placed at least one order--
select count(distinct user_id) as total_user from orders ;

-- Q25: How many  registered users hava never placed an order--
select count(distinct u.user_id) as totoa_order from users u
left join orders o
on u.user_id = o.user_id 
where o.order_id is null;

-- Q26: Which users have placed the highest number of orders? show the Top users--
select count(o.order_id) as Total_order, u.user_id, u.name from orders o
inner join users u
on u.user_id = o.user_id
group by u.user_id, u.name order by Total_order desc limit 10;

-- Q27: What is the average number of orders placed per user--
select avg(total_order) as avg_orders from(
select user_id, count(o.order_id) as total_order 
from  orders o 
group by user_id) as user_orders;

-- Q28: Which user has spent the highest total amount on orders--
select u.user_id, u.name,
sum(oi.quantity*oi.item_price) as total_spent
from users u
inner join orders o
on u.user_id = o.user_id 
inner join order_items oi
on o.order_id = oi.order_id
group by u.user_id, u.name
order by Total_spent desc limit 1;

-- Q29: Which products have been ordered the most? show top 10 products--
select P.Product_id, P.Product_name, count(oi.order_id) as total_order 
from products p
inner join order_items oi
on oi.product_id = p.Product_id
group by P.Product_name,P.Product_id
order by Total_order desc limit 10;

-- Q30: Which Product has generated the highest revenue--
select p.Product_id, P.product_name, sum(oi.quantity*oi.item_price) as Total_revenue
from Products P
inner join order_items oi
on oi.product_id = p.Product_id
group by P.product_id, p.product_name
order by Total_revenue desc limit 1;

-- Q31: How many product have never been ordered--
select count(p.product_id) as total_product
from products p
left join order_items oi
on oi.product_id = p.Product_id
where oi.order_id is null;

-- Q32: Which category has the highest number of products--
select Category, count(*) as Total_product from products
group by category order by Total_product desc limit 1;

-- Q33: What is the average price of product in each category--
select category, avg(price) as Average_price from products
group by category;

-- Q34: Witch category has generated the highest total revenue--
select p.category, sum(oi.quantity*oi.item_price) as Total_revenue
from products as p
inner join order_items as oi
on oi.product_id = p.Product_id
group by P.category order by total_revenue desc limit 1;

-- Q35: Witch costomer has purchase the highest number of different product--
select u.Name, u.user_id, count(distinct p.Product_id) as total_order
 from users u
inner join order_items oi
on u.user_id = oi.user_id 
inner join products p 
on oi.product_id = p.Product_id
group by u.name , u.user_id
order by total_order desc limit 1;

-- Q36: Witch product has been purchase by the highest number of different customers--
select P.Product_name, p.product_id, count(distinct u.user_id) as total_order
 from users u
inner join order_items oi
on u.user_id = oi.user_id 
inner join products p 
on oi.product_id = p.Product_id
group by p.product_name, p.product_id
order by Total_order desc limit 1;

-- Q37: Witch category has the highest number of unique customer--
select p.category,count(distinct oi.order_id) as total_customer
from products p
inner join order_items oi
on oi.product_id = p.Product_id
group by P.category order by total_customer desc limit 1;

-- Q38: Witch customer has spent the highest average amount per orderr--
select user_id,avg(order_total) as avg_order_value from(
select user_id,order_id, sum(quantity*item_price) as order_total
from order_items
group by user_id , order_id) as order_summary
group by user_id
order by avg_order_value desc limit 1;

-- Q39: Witch customer has placed orders in the highest number of different categories--
select u.user_id,u.name, count(distinct p.category) as total_category
from users u
inner join order_items oi
on u.user_id = oi.user_id 
inner join products p
on oi.product_id = p.Product_id
group by u.user_id,u.name
order by total_category desc limit 1;

-- Q40: Witch category has generated the highest total revenue--
select P.category , sum(oi.quantity*oi.item_price) as total_revenue
from products P
inner join order_items oi
on oi.product_id = p.Product_id
group by P.category
order by total_revenue desc limit 1;

-- Q41: Witch city has genreate the highest total revenue for the businees--
select  u.city, 
sum(oi.quantity*oi.item_price) as total_revenue from users u
inner join order_items oi
on oi.user_id = u.user_id
group by  u.city
order by Total_revenue desc limit 1;

-- Q42: Witch product has generated the highest average revenue per order--
select product_name, avg(total_revenue) as avg_revenue from ( 
select P.Product_name, oi.order_id, sum(oi.quantity*oi.item_price) as total_revenue
from order_items oi
inner join products P
on P.Product_id = oi.product_id
group by P.product_name, Order_id)t
group by product_name
order by avg_revenue desc limit 1;

-- Q43: Witch city has purchase the highest number of dirrerent product --
select u.city, count(distinct oi.product_id) as total_product
from users u
inner join order_items oi
on oi.user_id = u.user_id
group by u.city
order by total_product desc limit 1;

-- Q44: Witch category has been purchase by the highest number of different customer--
select p.category, count(distinct oi.user_id) as total_customer
from order_items oi
inner join products p
on p.product_id = oi.product_id
group by P.category
order by total_customer desc limit 1;

-- Q45: Witch customer has purchased has the highest quantity of products--
select u.name, u.user_id, sum(oi.quantity) as total_quantity 
from users u 
inner join order_items oi
on u.user_id = oi.user_id 
group by u.name,u.user_id
order by total_quantity desc limit 1;

-- Q46: Witch product has been purchased in the highest total quantity--
select p.product_id, p.product_name, sum(quantity) as total_quantity
from order_items oi
inner join products p
on p.product_id = oi.product_id
group by p.product_id, p.product_name
order by Total_quantity desc limit 1;

-- Q47: Witch customer has purchased the highest number of different products--
select u.user_id , u.name,
count(distinct oi.product_id) total_product from users u
inner join order_items oi
on u.user_id = oi.user_id
group by u.user_id, u.name
order by Total_product desc limit 1;

-- Q48: Witch city has the highest average order value--
 select city, avg(Total_revenue)as avg_order from (
 select u.city, u.user_id, oi.order_id ,sum(oi.quantity*oi.item_price)as total_revenue
 from users u
 inner join order_items oi
 on u.user_id = oi.user_id
 group by u.user_id, u.city, order_id)t
 group by city
 order by avg_order desc limit 1;
 
-- Q49: Witch category has the highest average product price--
select category, avg(price) as avg_price
from products 
group by category, product_name
order by avg_price desc limit 1;

-- Q50: Witch city has purchased the highest number of different categories --
 select u.city, count(distinct p.category) Total_category
 from users u
 inner join order_items oi
 on u.user_id = oi.user_id
inner join products p
on oi.product_id = p.product_id
group by u.city
order by total_category desc limit 1;

-- Q51: Witch customer has generated the highest total revenue--
select u.user_id, u.Name, sum(oi.quantity*oi.item_price) as total_revenue
from users u
inner join order_items oi
on u.user_id = oi.user_id
group by u.user_id, u.name
order by Total_revenue desc limit 1;

-- Q52: Witch category has generated the highest average revenue per order--
select category, avg(total_revenue) as Avg_revenue from(
select p.category, oi.order_id, sum(oi.quantity*oi.item_price) as Total_revenue
from order_items oi 
inner join products p
on p.product_id = oi.product_id
group by P.category, oi.order_id)t
group by category
order by Avg_revenue desc limit 1;

-- Q53: Witch customer has purchased from the highestt number of different categories--
select u.user_id, u.name, count(distinct p.category) as Total_order
from users u
inner join order_items oi
on u.user_id = oi.user_id
inner join products p
on oi.product_id = p.product_id
group by u.user_id, u.name
order by Total_order desc limit 1;

-- Q54: Witch product has been purchase by the highest number of different customer--
select count(distinct oi.user_id) as customer , p.product_name, 
p.product_id  from order_items oi
inner join products p
on p.product_id = oi.product_id 
group by p.product_name, p.product_id
order by customer desc limit 1;

-- Q55: Witch category has generated the highest total quantity sold--
select p.category, sum(oi.quantity) as total_quantity_sold
from order_items oi 
inner join products p
on p.product_id = oi.product_id
group by P.category
order by total_quantity_sold desc limit 1;

-- Q56: Witch category has been purchased by the highest number of different customer--
select p.category, count(distinct oi.user_id) as total_customer
from order_items oi 
inner join products p
on p.product_id = oi.product_id 
group by p.category
order by total_customer desc limit 1;

-- Q57: Witch customer has generated the highest  average revenue per orderr--
select user_id name, avg(revenue) as avg_revenue from (
select u.user_id, u.name,order_id,sum(oi.quantity*oi.item_price) as revenue 
from users u
inner join order_items oi
on u.user_id = oi.user_id
group by u.user_id, u.name, oi.order_id )t
group by name , user_id
order by avg_revenue desc limit 1;

-- Q58: Witch city has generated the highest average revenue per order--
select city, avg(total_revenue) as avg_revenue from(
select u.city, oi.order_id, sum(oi.quantity*oi.item_price) as total_revenue
from users u
join order_items oi
on u.user_id = oi.user_id
group by u.city, oi.order_id) t
group by city
order by avg_revenue desc limit 1;

-- Q59: Witch product has generated the highest total revenue--
select p.product_id, p.product_name, sum(oi.quantity*oi.item_price) as total_revenue
from order_items oi
inner join products p
on p.product_id = oi.product_id
group by p.product_id, p.product_name
order by total_revenue desc limit 1;

-- Q60: Witch category has generated the highest total reveneu--
select p.category , sum(oi.quantity*oi.item_price) as Total_revenue
from order_items oi
inner join products p
on p.product_id = oi.product_id
group by p.category
order by total_revenue desc limit 1;

-- Q61: Witch category has generated the highest total revenue in a single orderr--
select u.name, oi.order_id , sum(oi.quantity*oi.item_price) as Total_revenue
from users u
inner join order_items oi
on u.user_id = oi.user_id
group by  u.name, oi.order_id
order by total_revenue desc limit 1;

-- Q62: Witch product has generated the higest average revenue per order--
select product_id, product_name, avg(revenue) as Avg_revenue from (
select P.product_id,p.product_name, oi.order_id,
 sum(oi.quantity*oi.item_price) as revenue
from order_items oi inner join products p
on p.product_id = oi.product_id
group by  p.product_name, p.product_id, oi.order_id) t
group by product_name, product_id
order by Avg_revenue desc limit 1;

-- Q63: Witch category has generated the highest average revenue per order--
select category, avg(total_revenue) as avg_revenue from(
select p.category, oi.order_id, sum(oi.quantity*oi.item_price) as total_revenue
from order_items oi inner join products p
on oi.product_id = p.product_id
group by p.category, oi.order_id )t
group by category
order by avg_revenue desc limit 1;

-- Q64: Witch category has generated total revenue greaterr than 4000000--
select category, sum(quantity*price) as total_revenue
from order_items oi  inner join products p
on oi.product_id = p.product_id
group by category
having total_revenue >4000000;

-- Q65: Witch order has the maximum number of products--
select count(distinct p.product_id) as total_product , oi.order_id from order_items oi
inner join products p  
on oi.product_id = p.product_id
group by order_id
order by total_product desc limit 1;

-- Q66: Witch product has the lowest total quantity sold--
select p.product_id, p.product_name, sum(oi.quantity) total_quantity
from order_items oi
inner join products p
on oi.product_id = p.product_id
group by p.product_id, p.product_name
order by total_quantity asc limit 1;

-- Q67: Witch month generated the highest revenue--
select monthname(o.order_date) as month_name ,
sum(oi.quantity*oi.item_price) as total_revenue
from orders o 
inner join order_items oi
on o.order_id = oi.order_id
group by month_name
order by total_revenue desc limit 1;

-- Q68: Witch customer has placed the highest number of orders--
select u.name, u.user_id, count(o.order_id) as total_order
from users u 
inner join orders o
on o.user_id = u.user_id
group by u.name, u.user_id
order by total_order desc limit 1;

-- Q69: Witch ctegory has the highest number of products-- 
select category, count(distinct product_id) as total_product
from products p
group by category
order by total_product desc limit 1;

-- Q70: Witch month has recived the highest number of orderr=s--
select monthname(order_date) as month, count(distinct order_id) as total_order
from orders
group by month
order by total_order desc limit 1;