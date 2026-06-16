select gender,SUM(purchase_amount) as revenue
from customer
group by gender

Select customer_id,purchase_amount
from customer
where discount_applied='Yes' 
and purchase_amount>= (select AVG(purchase_amount) from customer);

Select item_purchased,ROUND(AVG(review_rating :: Numeric),2) as "Average Product Rating"
from customer
group by item_purchased
order by avg(review_rating) desc
limit 5

Select shipping_type
ROUND(AVG(purchase_amount),2)
from customer
where shipping_typein('Standard','Express')
group by shipping_type

select subscription_status,
COUNT(customer_id) as total_customers,
Round(AVG(purchase_amount),2) as avg_spend,
Round(SUM(purchase_amount),2) as total_revenue8
from customer
group by subscription_status
order by total_revenue,avg_spend desc;

Select item_purchased,
Round(100*SUM(CASE WHEN discount_applied ='Yes' then 1 else 0 END)/Count(*),2) as discount_rate
from customer
group by item_purchased
order by discount_rate desc
limit 5;

with customer_type as(
select customer_id,previous_purchases,
CASE
    WHEN previous_purchases =1 then'NEW'
	When previous_purchases between 2 and 10 then'Returning'
	ELSE 'loyal'
	END as customer_segment
	from customer
	)
select customer_segment,count(*) as "Number of Customers"
from customer_type
group by customer_segment
order by "Number of Customers" desc;

with otem_counts as(
select category,
item_purchased,
COUNT(customer_id) as total_orders
Row_NUMBER() ov
)
	

 
