-- PostgreSQL table: product_events
SELECT feature_name, COUNT(*) AS events,
       COUNT(DISTINCT user_id) AS unique_users,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS event_share_pct
FROM product_events
GROUP BY feature_name
ORDER BY events DESC;

SELECT plan_type, COUNT(DISTINCT user_id) AS users,
       COUNT(*) AS events,
       ROUND(AVG(session_minutes)::numeric, 2) AS avg_session_minutes,
       ROUND(AVG(key_action_completed)::numeric * 100, 2) AS key_action_rate_pct
FROM product_events
GROUP BY plan_type;

SELECT experiment_variant, COUNT(*) AS events,
       COUNT(DISTINCT user_id) AS users,
       SUM(key_action_completed) AS key_actions,
       ROUND(AVG(key_action_completed)::numeric * 100, 2) AS key_action_rate_pct
FROM product_events
GROUP BY experiment_variant;
