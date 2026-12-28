-- Creating View
create or replace view order_economics as
select o.order_id, o.customer_id, o.order_date, Date_Trunc('month',o.order_date) as order_month, o.city, o.order_status,
    o.delivery_time_mins, o.discount_code, o.discount_amount_inr,
    sum(oi.quantity * oi.unit_price_inr) as order_gross_rev,
    sum(oi.quantity * oi.unit_price_inr) - o.discount_amount_inr as order_net_rev,
    sum(oi.quantity * oi.unit_cogs_inr) as order_cogs
from orders o
join order_items oi on o.order_id = oi.order_id
group by o.order_id, o.customer_id, o.order_date, o.city, o.order_status, o.delivery_time_mins, o.discount_code, o.discount_amount_inr;
