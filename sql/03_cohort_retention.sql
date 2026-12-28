-- Cohort Retention: of the customers who placed their first delivered order in Month X, what % returned in subsequent months?
with customer_cohorts as(
    select customer_id, min(order_month) as cohort_month
    from order_economics
    where order_status = 'Delivered'
    group by customer_id),
cohort_activity as(
   select cc.cohort_month,
   datediff('month',cc.cohort_month,v.order_month) as month_index,
   count(distinct v.customer_id) as active_customers
   from customer_cohorts cc
   join order_economics v on cc.customer_id=v.customer_id
   where v.order_status = 'Delivered'
   group by cc.cohort_month, month_index)
select cohort_month, month_index,
first_value(active_customers) over (partition by cohort_month order by month_index) as cohort_size,
active_customers,
round(active_customers*100.0/first_value(active_customers) over (partition by cohort_month order by month_index),2) as retention_rate_pct
from cohort_activity
order by cohort_month, month_index;
