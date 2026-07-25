CREATE DATABASE IF NOT EXISTS customer_behavior
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE customer_behavior;

SELECT COUNT(*) AS customer_count
FROM customer;

select gender, SUM(purchase_amount) as revenue
from customer
group by gender;

select customer_id, purchase_amount 
from customer 
where discount_applied = 'Yes' and purchase_amount >= (select AVG(purchase_amount) from customer);

SELECT item_purchased,
       ROUND(AVG(CAST(review_rating AS DECIMAL(3,1))), 2) AS average_product_rating
FROM customer
GROUP BY item_purchased
ORDER BY average_product_rating DESC
LIMIT 5;

select shipping_type, 
ROUND(AVG(purchase_amount),2)
from customer
where shipping_type in ('Standard','Express')
group by shipping_type;

SELECT subscription_status,
       COUNT(customer_id) AS total_customers,
       ROUND(AVG(purchase_amount),2) AS avg_spend,
       ROUND(SUM(purchase_amount),2) AS total_revenue
FROM customer
GROUP BY subscription_status
ORDER BY total_revenue DESC, avg_spend DESC;

SELECT item_purchased,
       ROUND(100.0 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;

with customer_type as (
SELECT customer_id, previous_purchases,
CASE 
    WHEN previous_purchases = 1 THEN 'New'
    WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
    ELSE 'Loyal'
    END AS customer_segment
FROM customer)
select customer_segment,count(*) AS "Number of Customers" 
from customer_type 
group by customer_segment;

WITH item_counts AS (
    SELECT category,
           item_purchased,
           COUNT(customer_id) AS total_orders,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY COUNT(customer_id) DESC) AS item_rank
    FROM customer
    GROUP BY category, item_purchased
)
SELECT item_rank,category, item_purchased, total_orders
FROM item_counts
WHERE item_rank <=3;

SELECT subscription_status,
       COUNT(customer_id) AS repeat_buyers
FROM customer
WHERE previous_purchases > 5
GROUP BY subscription_status;

SELECT 
    age_group,
    SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY age_group
ORDER BY total_revenue desc;

-- Q11. 不同性别在各商品类别中的平均消费额是否不同？
SELECT
    category,
    gender,
    ROUND(AVG(purchase_amount), 2) AS avg_purchase_amount,
    COUNT(*) AS customer_count
FROM customer
GROUP BY category, gender
ORDER BY category, avg_purchase_amount DESC;

-- Q12. 不同支付方式的客户规模、平均消费额和总收入如何？
SELECT
    payment_method,
    COUNT(*) AS customer_count,
    ROUND(AVG(purchase_amount), 2) AS avg_purchase_amount,
    ROUND(SUM(purchase_amount), 2) AS total_revenue
FROM customer
GROUP BY payment_method
ORDER BY total_revenue DESC, avg_purchase_amount DESC;

-- Q13. 使用折扣是否与更高的消费额或评分有关？
SELECT
    discount_applied,
    COUNT(*) AS customer_count,
    ROUND(AVG(purchase_amount), 2) AS avg_purchase_amount,
    ROUND(AVG(review_rating), 2) AS avg_review_rating,
    ROUND(SUM(purchase_amount), 2) AS total_revenue
FROM customer
GROUP BY discount_applied
ORDER BY avg_purchase_amount DESC;