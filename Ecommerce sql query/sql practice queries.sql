create database d;
use d;
select * from ecommerce;

CREATE TABLE `ecommerce1` (
  `OrderID` text,
  `Product` text,
  `Category` text,
  `Brand` text,
  `Platform` text,
  `City` text,
  `Price` double DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  `TotalAmount` double DEFAULT NULL,
  `Rating` double DEFAULT NULL,
  `Reviews` int DEFAULT NULL,
  `OrderDate` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert ecommerce1
select * from ecommerce;

select * from ecommerce1;

#Total number of orders
select count(Orderid) from ecommerce1;

#Total Amount for electronics category
select round(sum(totalamount),2) from ecommerce1
where category = "Electronics";

#Display the Product, Category, Brand, Price, and Quantity for all orders.
select product , category , brand , price , quantity from ecommerce1;

#Display all orders where Price is greater than 12000 and Rating is above 4.
select * from ecommerce1 where price > 12000 and rating > 2;

#Display the top 10 most expensive products.
select product , totalamount from ecommerce1
order by totalamount desc
limit 10;

#Find the total sales (TotalAmount) for each Category.
select round(sum(totalamount)) from ecommerce1;

#Display the average Rating of each Platform, sorted from highest to lowest.
select Platform , round(avg(rating),2) from ecommerce1 
group by platform order by avg(rating) desc;

#Display products whose Price is greater than the average Price.
select product , price from ecommerce1
where price > (select avg(price) from ecommerce1);

#Display all orders whose TotalAmount is greater than the average TotalAmount.
select orderid , product , category , totalamount from ecommerce1 
where totalamount > (select avg(totalamount) from ecommerce1);

select * from ecommerce1;

#Find the Brand with the highest average Rating.
select brand , round(avg(rating),2) from ecommerce1
group by brand
order by avg(rating) desc limit 1;

#Find the average Price of products in each Category.
select product , round(avg(price),2) as avg_price from ecommerce1
group by product;

#Find the highest TotalAmount among all orders.
select max(totalamount) as max_amount from ecommerce1 ;

#Find the lowest Rating in the dataset.
select min(rating) as min_rating from ecommerce1;

#Count the number of orders placed on each Platform.
select platform , count(orderid) from ecommerce1
group by platform;

#Find the top 3 cities with the highest total sales.
select city,round(sum(totalamount),2) as total_revenue from ecommerce1
group by city order by total_revenue desc limit 3;

#Display products whose Price is above the average Price and sort them by Price (Descending).
select product , price from ecommerce1 
where price > (select avg(price) from ecommerce1)
order by price desc;

#Create a Sales Summary View
create view category_sale as
select category , round(sum(totalamount),2) as total_revenue , sum(quantity) as total_quantity from ecommerce1
group by category;
select * from category_sale;

#Create a View for High-Rated Products
create view high_rated_products as
select product , category , brand ,price, rating from ecommerce
where rating >=4;
select * from high_rated_products;

#Create an Index for Faster Product Search
#Suppose users frequently search products by Category.
create index idx_category
on ecommerce1(category(20));

select * from ecommerce1
where category = "Electronics";

#Create indexes on the following columns:
#Brand
#OrderDate
create index idx_brand
on ecommerce1(brand(20),orderdate(20));

select * from ecommerce1 where brand = "Samsung" and orderdate <= "01-07-2024";

#Create a view named Platform_Sales that displays:
create view platform_sales as
select platform , round(sum(totalamount),2) as total_revenue , avg(rating) as avg_rating from ecommerce1
group by platform;

#Then create an index on the Platform column and write a query to retrieve only the Amazon sales data from the view.
create index idx_platform
on ecommerce1(platform(20));

select * from platform_sales where platform = "Amazon";

