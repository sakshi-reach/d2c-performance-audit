-- RFM Segmentation on delivered orders
with customer_rfm as(
    select customer_id,
    datediff('day',max(order_date),date '2026-10-31') as recency_days,
    count(order_id) as frequency,
    round(sum(order_net_rev),2) as monetary
    from order_economics
    where order_status = 'Delivered'
    group by customer_id),
rfm_scores as(
    select *,
    ntile(4) over(order by recency_days desc) as r_score,
    ntile(4) over(order by frequency asc) as f_score,
    ntile(4) over(order by monetary asc) as m_score
    from customer_rfm),
rfm_segments as(
select *,
case
when r_score >=3 and f_score >=3 and m_score >=3 then 'Champions'
when f_Score >=3 then 'Loyal'
when r_score <=2 and f_score>=2 then 'At Risk'
else 'Low Value'
end as segment
from rfm_scores)
select segment,
count(customer_id) as customer_count,
round(avg(recency_days),1) as avg_recency_days,
round(avg(frequency),1) as avg_frequency,
round(sum(monetary),2) as total_revenue,
round(sum(monetary) * 100.0 / sum(sum(monetary)) over(),2) as revenue_share_pct
from rfm_segments
group by segment
order by total_revenue desc;
