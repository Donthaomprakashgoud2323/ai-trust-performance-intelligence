# 2. E-commerce Product Analytics

**Business question:** Where do sessions convert, and which acquisition channels and devices contribute most to orders and revenue?

**Dataset:** 6,000 synthetic sessions. Put `ecommerce_sessions.csv` in this folder's `data/` directory.

**KPIs:** sessions, unique users, add-to-cart rate, purchase conversion rate, revenue, average order value and revenue per session.

## Power BI pages
1. Funnel KPI cards and channel conversion.
2. Revenue by product category and acquisition channel.
3. Device comparison and session engagement.

## DAX examples
```DAX
Sessions = DISTINCTCOUNT(ecommerce_sessions[session_id])
Purchases = SUM(ecommerce_sessions[purchased])
Conversion Rate = DIVIDE([Purchases], [Sessions])
Revenue = SUM(ecommerce_sessions[revenue_usd])
AOV = DIVIDE([Revenue], [Purchases])
Add To Cart Rate = DIVIDE(SUM(ecommerce_sessions[added_to_cart]), [Sessions])
Revenue Per Session = DIVIDE([Revenue], [Sessions])
```

## Decision framing
Compare channel conversion with revenue per session and sample size. Do not shift acquisition spend based on conversion rate alone. Check device-specific friction before recommending UX changes.

All session data is simulated and should not be presented as real business performance.
