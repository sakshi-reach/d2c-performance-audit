-- 1. Check for duplicate order_id and customer_id
select order_id, count(*) as duplicate_count
from orders
group by order_id
having count(*) > 1;

select customer_id, count(*) as duplicate_count
from customers
group by customer_id
having count(*)>1;

-- 2. Check for orphan records in order_items table
select count(*) as orphan_rows
from order_items oi
left join products p on oi.sku_id = p.sku_id
where p.sku_id is NULL;

select count(*) as orphan_rows
from order_items oi
left join orders o on oi.order_id = o.order_id
where o.order_id is null;

-- 3. NULL check on delivery_time_mins by order_status
select order_status, count(*) as NULL_Count_delivery_time_mins
from orders
where delivery_time_mins is NULL
group by order_status;

--4. Impossible values: quantity <= 0, unit_price_inr <= 0, or discount_amount_inr < 0?
select count(*) as impossible_value_row_count
from order_items
where quantity <=0 or unit_price_inr <=0 or unit_cogs_inr<=0;

select count(*) as impossible_value_row_count
from orders
where discount_amount_inr<0;
