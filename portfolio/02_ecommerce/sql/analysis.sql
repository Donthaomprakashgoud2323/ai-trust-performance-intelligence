-- PostgreSQL table: ecommerce_sessions
SELECT acquisition_channel,
       COUNT(*) AS sessions,
       SUM(purchased) AS orders,
       ROUND(100.0 * SUM(purchased) / COUNT(*), 2) AS conversion_pct,
       ROUND(SUM(revenue_usd)::numeric, 2) AS revenue,
       ROUND((SUM(revenue_usd) / NULLIF(SUM(purchased), 0))::numeric, 2) AS aov
FROM ecommerce_sessions
GROUP BY acquisition_channel
ORDER BY revenue DESC;

SELECT device, COUNT(*) AS sessions,
       SUM(added_to_cart) AS carts,
       SUM(purchased) AS orders,
       ROUND(100.0 * SUM(purchased) / COUNT(*), 2) AS conversion_pct
FROM ecommerce_sessions
GROUP BY device
ORDER BY sessions DESC;

SELECT product_category, COUNT(*) AS sessions,
       SUM(purchased) AS orders,
       ROUND(SUM(revenue_usd)::numeric, 2) AS revenue
FROM ecommerce_sessions
GROUP BY product_category
ORDER BY revenue DESC;
