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
