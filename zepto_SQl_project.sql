use zepto;
show tables;
select * from zepto_v2;

select count(*) from zepto_v2;
-- alter table
alter table zepto_v2 rename column ï»¿Category to category;
alter table zepto_v2 add ID serial primary key first;

-- check null values
select * from zepto_v2 
where name is null
or
category is null
or
mrp is null
or
discountPercent is null
or
availableQuantity is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;

-- check differnet categories 
select distinct category from zepto_v2 order by category;

-- check how many are in stock and how many are out of stock
 select outofStock ,count(ID) from zepto_v2 group by outofStock;
 
 -- product name present multiple times
 select name, count(ID) as 'number of SKU' from zepto_v2 group by name having count(ID)>1 order by count(ID) desc;
 
 -- data cleaning
 
 -- 1. check for products where price is zero
 select * from zepto_v2 where mrp=0 or discountedSellingPrice=0;
 delete from zepto_v2 where mrp=0;
 
 -- to unable safe mode because i was unable to perfom the delete operation 
 -- disabling safe mode
 set sql_safe_updates=0;
 -- enable safe mode
 set sql_safe_updates=1;

-- 2. covert mrp which is paise to rupees
update zepto_v2 set mrp=mrp/100.0 , discountedSellingPrice=discountedSellingPrice/100.0;

-- 3. find to top 10 best value products based on discount percentage
 select * from zepto_v2 
 order by discountPercent desc limit 10;
 
 -- 4. what are the products with high mrp but out of stock
 select distinct name, mrp 
 from zepto_v2 
 where mrp>300 and outOfStock = true 
 order by mrp desc;
 
 -- 5.calculate estimated revenue for each category
 select category, sum(discountedSellingPrice*availableQuantity) as total_revenue
 from zepto_v2 group by category order by total_revenue;
 
 -- 6.find all product where MRP is greater than 500 and discount less than 10%
 select ID,mrp,name 
 from zepto_v2 
 where mrp>500 and discountPercent<10 
 order by mrp desc, discountPercent desc;
 
 -- 7.Identify the top 5 categories offering the highest average discount percentage
 select category, round(avg(discountPercent),2) as avg_discount from zepto_v2
 group by category order by avg_discount desc
 limit 5;
 
 -- 8.find the price per gram for products above 100g and sort by best value
 select name, weightInGms, discountedSellingPrice, 
 round (discountedSellingPrice/weightInGms,2) as price_per_grm
 from zepto_v2 where weightInGms>100 order by price_per_grm;
 
 -- 9.group the products into categories like low, medium, bulk
 select name, weightInGms,
 case when weightInGms < 1000 then'less'
      when weightInGms<5000 then 'medium'
      else 'bulk'
      end as weight_category
from zepto_v2;

-- 10. what is the total Inventory Weight Per Category
select category,
sum(weightInGms*availableQuantity) as total_weight
from zepto_v2
group by category order by total_weight;