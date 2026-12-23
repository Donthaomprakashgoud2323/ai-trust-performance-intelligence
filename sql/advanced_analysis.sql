-- Advanced PostgreSQL analysis.
-- Requires the ai_interactions table created in analysis.sql.
-- Both flag columns are INTEGER values (0/1), matching the source CSV.

-- 1. Sentiment distribution
SELECT feedback_sentiment,
       COUNT(*) AS interactions,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_pct
FROM ai_interactions
GROUP BY feedback_sentiment
ORDER BY interactions DESC;

-- 2. Model scorecard
SELECT model,
       COUNT(*) AS interactions,
       ROUND(AVG(accuracy_score), 2) AS avg_accuracy,
       ROUND(100.0 * AVG(hallucination_flag), 2) AS hallucination_rate_pct,
       ROUND(100.0 * AVG(helpful_flag), 2) AS helpful_rate_pct,
       ROUND(AVG(user_rating), 2) AS avg_rating,
       ROUND(AVG(response_time_sec), 2) AS avg_response_seconds
FROM ai_interactions
GROUP BY model
ORDER BY avg_rating DESC;

-- 3. Use-case scorecard
SELECT use_case,
       COUNT(*) AS interactions,
       ROUND(AVG(accuracy_score), 2) AS avg_accuracy,
       ROUND(100.0 * AVG(hallucination_flag), 2) AS hallucination_rate_pct,
       ROUND(100.0 * AVG(helpful_flag), 2) AS helpful_rate_pct,
       ROUND(AVG(user_rating), 2) AS avg_rating,
       ROUND(AVG(response_time_sec), 2) AS avg_response_seconds
FROM ai_interactions
GROUP BY use_case
ORDER BY hallucination_rate_pct DESC;

-- 4. Prompt-category quality
SELECT prompt_category,
       COUNT(*) AS interactions,
       ROUND(AVG(accuracy_score), 2) AS avg_accuracy,
       ROUND(100.0 * AVG(hallucination_flag), 2) AS hallucination_rate_pct
FROM ai_interactions
GROUP BY prompt_category
ORDER BY hallucination_rate_pct DESC;

-- 5. Review queue
SELECT interaction_id, date, model, use_case, prompt_category,
       accuracy_score, hallucination_flag, helpful_flag, user_rating,
       feedback_sentiment, response_time_sec
FROM ai_interactions
WHERE hallucination_flag = 1 OR accuracy_score < 60
ORDER BY hallucination_flag DESC, accuracy_score ASC;

-- 6. Monthly trend
SELECT DATE_TRUNC('month', date)::date AS month,
       COUNT(*) AS interactions,
       ROUND(AVG(accuracy_score), 2) AS avg_accuracy,
       ROUND(100.0 * AVG(hallucination_flag), 2) AS hallucination_rate_pct,
       ROUND(AVG(response_time_sec), 2) AS avg_response_seconds
FROM ai_interactions
GROUP BY 1
ORDER BY 1;

-- 7. Rating and sentiment cross-check
SELECT feedback_sentiment,
       COUNT(*) AS interactions,
       ROUND(AVG(user_rating), 2) AS avg_rating
FROM ai_interactions
GROUP BY feedback_sentiment
ORDER BY avg_rating DESC;
