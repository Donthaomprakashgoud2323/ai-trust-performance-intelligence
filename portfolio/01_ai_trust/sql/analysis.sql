-- PostgreSQL table: ai_interactions
SELECT model,
       COUNT(*) AS interactions,
       ROUND(AVG(accuracy_score)::numeric, 2) AS avg_accuracy,
       ROUND(AVG(hallucination_flag)::numeric * 100, 2) AS hallucination_pct,
       ROUND(AVG(user_rating)::numeric, 2) AS avg_rating,
       ROUND(AVG(response_time_sec)::numeric, 2) AS avg_latency_sec,
       ROUND(AVG(cost_usd)::numeric, 4) AS avg_cost_usd
FROM ai_interactions
GROUP BY model
ORDER BY avg_accuracy DESC;

SELECT use_case,
       COUNT(*) AS interactions,
       ROUND(AVG(hallucination_flag)::numeric * 100, 2) AS hallucination_pct,
       ROUND(AVG(user_rating)::numeric, 2) AS avg_rating
FROM ai_interactions
GROUP BY use_case
ORDER BY hallucination_pct DESC;

SELECT model, use_case,
       ROUND(AVG(accuracy_score)::numeric, 1) AS accuracy,
       ROUND(AVG(user_rating)::numeric, 2) AS rating,
       COUNT(*) AS sample_size
FROM ai_interactions
GROUP BY model, use_case
HAVING COUNT(*) >= 10
ORDER BY accuracy DESC;
