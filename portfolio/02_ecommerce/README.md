# 2. E-commerce Product Analytics

![E-commerce dashboard concept](images/ecommerce-dashboard.svg)

*Illustrative design preview only. This is not a Power BI screenshot, and the displayed KPI values are placeholders.*

**Business question:** Where do sessions convert, and which acquisition channels and devices contribute to orders and revenue?

**Dataset:** 1,000 simulated website sessions in `data/ecommerce_sessions.csv`.

## KPIs
- Sessions and orders
- Purchase conversion rate = orders / sessions
- Add-to-cart rate = sessions with cart / sessions
- Revenue and average order value
- Revenue per session

## Files
- `sql/analysis.sql`: PostgreSQL queries.
- `powerbi/measures.dax`: Power BI measures.
- `powerbi/dashboard-guide.md`: beginner dashboard steps.

## Analysis questions
1. Which channel has the highest conversion rate?
2. Which device has the highest order count?
3. Which product category generates the most revenue?
4. Is the channel with the most sessions also the channel with the best conversion?

All records are simulated. Do not present these figures as real business results.
