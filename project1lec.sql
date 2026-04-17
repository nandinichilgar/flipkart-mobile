create database bca;
use bca;
select*from flipkartmobile ;

# 1) To show the topmost solded brands on the basis of the num_ of ratings
select brand, sum(num_of_ratings) as total_unit_sold
from flipkartmobile
GROUP by brand 
order by total_unit_sold desc
limit 3;

# 2) To show the topmost 3 models by people_ratings/ customers ratings

SELECT model, avg(ratings) as rating
FROM flipkartmobile
GROUP by model
ORDER BY rating DESC
LIMIT 3;


# 3) To show the base color sold as total count of base of color solds

select base_color, count(*) as total_count
FROM flipkartmobile
GROUP by base_color
ORDER BY total_count DESC
LIMIT 5;

# 4) To show the topmost 3 solded proccessor as per by the total no of ratings

SELECT Processor, SUM(ratings) AS rating
FROM flipkartmobile
GROUP BY Processor
ORDER BY rating DESC
LIMIT 3;

#5) To show the topmost of solded 4 screen size as on thier purchase_count

SELECT Screen_Size, count(*) AS purchase_count
FROM flipkartmobile
GROUP BY Screen_Size
ORDER BY purchase_count DESC
LIMIT 4;

# 6) To show the topmost 3 ROM on basis of their ratings 

SELECT ROM, avg(ratings) as rating
FROM flipkartmobile
GROUP by ROM
ORDER BY Rating DESC
LIMIT 3;

# 7) To show the topmost 3 solded RAM on basis of avg_ratings

select RAM, avg(ratings) as rating
FROM  flipkartmobile
GROUP by RAM
order by rating desc
limit 3;

# 8) To show num_rear_camera  as num_front_camera as in the form of the ratings 

SELECT num_rear_camera,num_front_camera ,avg(ratings) as rating 
FROM flipkartmobile
GROUP by num_rear_camera, num_front_camera 
ORDER BY rating DESC;

# 9)To show that the topmost solded display size (Sales) as their max sales

select display_size,max(sales) as sale
from flipkartmobile
group by display_size 
order by sale desc;

# 10) to show the battery_Capcaity in the terms of discount_percent

SELECT battery_capacity,MAX(discount_percent) AS discount_percent
FROM flipkartmobile
GROUP BY battery_capacity
ORDER BY discount_percent DESC;

# 11) To show the num_of_ratings (ratings) as average ratings on the basis of num_of_ ratings 

SELECT num_of_ratings, avg(ratings) AS average_rating
FROM flipkartmobile
GROUP BY num_of_ratings
ORDER BY average_rating DESC;

# 12)To show the sales price as the total sales solded

SELECT SUM(sales_price) AS total_sales
FROM flipkartmobile;

#  13) TO show the discount_percent as the most sales solded (top 5) 

SELECT discount_percent, sum(sales) as sales
FROM flipkartmobile
GROUP BY discount_percent
ORDER BY sales DESC
limit 5;
 
#  14) To show sales_price as avg(ratings) in the form of ratings

SELECT sales_price,avg(ratings) as ratings
FROM flipkartmobile
GROUP BY sales_price
ORDER BY ratings DESC;

#15)To  show the topmost model offering the most discount percentage

SELECT model,avg(discount_percent) as discount_percent
FROM flipkartmobile
group by model
ORDER BY discount_percent DESC
LIMIT 1;

# 16) To show the topmost brand model on basis of their sales (top3) 

SELECT brand,model, sum(sales) as total_sales
FROM flipkartmobile
group by brand,model
ORDER BY total_sales DESC
LIMIT 3;

# 17) To show the topmost combination of RAM and ROM on basis of ratings 

SELECT RAM,ROM,avg(ratings) AS avg_rating
FROM flipkartmobile
GROUP BY RAM, ROM
ORDER BY avg_rating DESC
LIMIT 1;

# 18) TO show the topmost battery capacity having highest msot top_sales offered 

SELECT battery_capacity, sum(sales) AS total_sales
FROM flipkartmobile
GROUP BY battery_capacity
ORDER BY total_sales DESC
LIMIT 1;
 
 












