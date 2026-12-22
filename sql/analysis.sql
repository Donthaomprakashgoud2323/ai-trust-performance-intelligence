-- AI Trust & Performance Intelligence Platform (PostgreSQL)
CREATE TABLE ai_interactions (
 interaction_id VARCHAR(20) PRIMARY KEY, interaction_date DATE, product VARCHAR(80), model VARCHAR(40), use_case VARCHAR(80), prompt_category VARCHAR(60), response_time_sec NUMERIC(8,2), accuracy_score INT, hallucination_flag BOOLEAN, helpful_flag BOOLEAN, user_rating INT, feedback_sentiment VARCHAR(20), prompt_tokens INT, response_tokens INT
);
-- Import AI_Interactions_500_Simulated.csv into this table after creating it.
SELECT COUNT(*) AS total_interactions, ROUND(AVG(accuracy_score),2) AS avg_accuracy_pct, ROUND(100.0*AVG(hallucination_flag::int),2) AS hallucination_rate_pct, ROUND(AVG(response_time_sec),2) AS avg_response_seconds, ROUND(100.0*AVG(helpful_flag::int),2) AS helpful_rate_pct, ROUND(AVG(user_rating),2) AS avg_rating FROM ai_interactions;
SELECT model, COUNT(*) interactions, ROUND(AVG(accuracy_score),1) avg_accuracy, ROUND(100.0*AVG(hallucination_flag::int),1) hallucination_rate, ROUND(AVG(response_time_sec),2) avg_latency, ROUND(AVG(user_rating),2) avg_rating FROM ai_interactions GROUP BY model ORDER BY avg_accuracy DESC;
SELECT use_case, COUNT(*) interactions, ROUND(AVG(accuracy_score),1) avg_accuracy, ROUND(100.0*AVG(helpful_flag::int),1) helpful_rate FROM ai_interactions GROUP BY use_case ORDER BY interactions DESC;
SELECT prompt_category, COUNT(*) interactions, ROUND(100.0*AVG(hallucination_flag::int),1) hallucination_rate FROM ai_interactions GROUP BY prompt_category ORDER BY hallucination_rate DESC;
SELECT * FROM ai_interactions WHERE hallucination_flag=true ORDER BY accuracy_score ASC;
