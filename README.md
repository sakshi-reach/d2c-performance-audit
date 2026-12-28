# D2C Performance Audit (Nov 2025 – Oct 2026)

**[View Live Interactive Dashboard on Tableau Public](https://public.tableau.com/views/D2C_Performance_Audit/D2CPerformanceAudit?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

![D2C Performance Audit Dashboard](dashboardD2C.png)

# Data - 
1. orders - orders placed from Nov 2025 to Oct 2026 by customers. These orders can either be successful (Delivered) or unsuccessful (Returned/Spoiled or Cancelled), with additional details for each unique order.
2. order_items - for each unique order, the item lists get a unique order_item_id. These are further linked to the respective SKUs, having additional details (quantity, selling price and cost - dynamic as per market/supplier standards)
3. products - A total of 24 SKUs divided into 6 categories with additional details for packaging size, selling price, base cost, and shelf life.
4. customers - customer details regarding acquisition channel with city division.

# Dashboard -
1. Net Revenue, gross margin % - for delivered orders
2. The revenue has grown roughly 126% from Nov 2025 to Oct 2026, which shows great business momentum. However, MoM dips can be seen for Feb 2026 (-Rs. 30,000), which might be due to 3 fewer days in the month of Feb. For June 2026 (-Rs. 50,000), this should be further investigated on the basis of demographic/seasonal/religious behaviours, or other metrics such as customer feedback, order status, etc., to get an idea of what really made that number drop.
3. The mid-year period (Jun-Aug 2026) shows a dip in gross margin % compared to the usual trend; this might be due to food inflation that caused a rise in COGS. If not food inflation, other reasons for this should be investigated in v2.
4. Most of the revenue comes from fresh food categories, though the gross margin is higher for the processed ones [23-25% GM (fresh) vs 42-45% GM (processed)]. This clearly suggests that more customer pull is coming from the lower-margin categories, which might help in keeping the churn rates low. 
5. The ideal delivery SLA bucket is <=60 mins; 61-75 mins shows a slight delay while >75 mins points to late delivery. Spoilage rate for fish & seafood spikes much higher (1.7% to 20.8%) for late deliveries. The operations team should be notified about this to take appropriate action.
6. For the 6 operational cities, the net revenue and order volume reflects the market size. The fulfillment rate % is lower for Mumbai and Chennai when compared with other cities (check for Returned/Spoiled and Cancelled orders). Gross margin % for Pune and Chennai is lower when compared with other cities; this might be due to higher purchase prices from the suppliers because of lower stock requirements, which do not come with bulk discounts.

# Technical and Domain Nuances -
1. Delivered Orders - used COUNTD so that distinct order ids are considered instead of repeated order ids from the order_items table.
2. Showcased currency figures in lakhs to fit the Indian business context; created two separate calculated fields for gross revenue and gross revenue (in lakhs) so the gross margin % can be calculated on raw numbers [gross revenue] for accurate figures.
3. The category filter is not applicable for the ‘Fish Spoilage by SLA’ chart to keep the essence of the information that particular chart is supposed to show, i.e., not for other categories.

---

## SQL Analysis & Key Findings (DuckDB)

**Data Quality Audit [01_data_audit.sql](sql/01_data_audit.sql):**
1. Zero duplicate primary keys (‘order_id’, ‘customer_id’)
2. Zero orphan line items via ‘LEFT JOIN...IS NULL’ anti-joins
3. Zero nulls in delivery_time_mins column by order_status
4. Zero invalid quantities, prices, or negative discounts

**Creating View [02_views.sql](sql/02_views.sql):**
Deriving columns from orders and order_items to create order_economics view. order_month column is created to further calculate monthly difference for the cohort retention analysis, hence helps in keeping the downstream queries consistent. This view also has gross revenue, net revenue and cogs for each unique order.

**Cohort Retention [03_cohort_retention.sql](sql/03_cohort_retention.sql): of the customers who placed their first delivered order in Month X, what % returned in subsequent months?**
1. min(order_month) for cohort division
2. datediff(‘month’,initial_month,subsequent_month) for cohort age
3. first_value() window functions for month 0 to get cohort_size
![Cohort Retention](cohort_retention.png)
Cohort-wise Retention rate percent range for subsequent months:
- Nov 2025: 45-55%
- Dec 2025: 41-52%
- Jan 2026: 38-48%
- Feb 2026: 36-48%
- Mar 2026: 32-43%
- Apr 2026: 33-39%
- May 2026: 36-43%
- Jun 2026: 30-37%
- Jul 2026: 29-34%
- Aug 2026: 26-27%
- Sep 2026: 21% for next month
- Oct 2026: Last month
             The retention rate has decreased for the later cohort months. The stabilized cohort count is 150-170 new customers/month (Feb-Jun 2026, having 33-38% month 1 retention), retention slipped from 29% (Jul) to 27.6%(Aug) to 21.1%(Sep) for month 1. Importantly, Nov-Dec 2025 cohorts are inflated because of left censoring. These existing repeat buyers might have placed their first order in Oct 2025 or before.

**RFM Segmentation on delivered orders [04_rfm_segmentation.sql](sql/04_rfm_segmentation.sql):**
Recency, frequency, and monetary values are used to calculate scores using the ntile(4) window function. Based on the scores, customers are divided into 4 segments.
![RFM](rfm.png)
‘Champions’ and ‘Loyal’ are 50% of the total customers, generating 82.3% of net revenue (₹77.38L of ₹94.03L). Though the customer count for ‘Low Value’ customers is the most, it gets to this bucket because of low order frequency. They can be pushed to the ‘Loyal’ customers bucket by implementing strategies to increase their order volume count. Customers in the ‘At Risk’ bucket clearly show that they have either moved to an alternative option or simply were occasional buyers. This should be further investigated in v2.




