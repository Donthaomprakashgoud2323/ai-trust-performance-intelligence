-- AI Trust & Performance Intelligence Platform
-- PostgreSQL setup. CSV columns are: interaction_id, date, ..., numeric 0/1 flags.

CREATE TABLE IF NOT EXISTS ai_interactions (
    interaction_id VARCHAR(20) PRIMARY KEY,
    date DATE NOT NULL,
    product VARCHAR(80),
    model VARCHAR(40),
    use_case VARCHAR(80),
    prompt_category VARCHAR(60),
    response_time_sec NUMERIC(8,2),
    accuracy_score INTEGER,
    hallucination_flag INTEGER CHECK (hallucination_flag IN (0, 1)),
    helpful_flag INTEGER CHECK (helpful_flag IN (0, 1)),
    user_rating INTEGER CHECK (user_rating BETWEEN 1 AND 5),
    feedback_sentiment VARCHAR(20),
    prompt_tokens INTEGER,
    response_tokens INTEGER
);

-- If you already created the OLD version of this table, run this one-time
-- migration before running the queries below. Do NOT run it on a fresh table.
-- ALTER TABLE ai_interactions RENAME COLUMN interaction_date TO date;
-- ALTER TABLE ai_interactions
--   ALTER COLUMN hallucination_flag TYPE INTEGER
--   USING CASE WHEN hallucination_flag THEN 1 ELSE 0 END;
-- ALTER TABLE ai_interactions
--   ALTER COLUMN helpful_flag TYPE INTEGER
--   USING CASE WHEN helpful_flag THEN 1 ELSE 0 END;

-- Import data/AI_Interactions_500_Simulated.csv into this table.
-- In pgAdmin: right-click table > Import/Export Data > Import > CSV,
-- enable Header, choose comma delimiter, and map columns in CSV order.

-- Overall KPI scorecard
SELECT
    COUNT(*) AS total_interactions,
    ROUND(AVG(accuracy_score), 2) AS average_accuracy,
    ROUND(100.0 * AVG(hallucination_flag), 2) AS hallucination_rate_pct,
    ROUND(100.0 * AVG(helpful_flag), 2) AS helpful_rate_pct,
    ROUND(AVG(response_time_sec), 2) AS average_response_seconds,
    ROUND(AVG(user_rating), 2) AS average_user_rating,
    ROUND(100.0 * COUNT(*) FILTER (WHERE feedback_sentiment = 'Negative') / NULLIF(COUNT(*), 0), 2) AS negative_feedback_pct
FROM ai_interactions;

-- Model comparison
SELECT
    model,
    COUNT(*) AS interactions,
    ROUND(AVG(accuracy_score), 2) AS average_accuracy,
    ROUND(100.0 * AVG(hallucination_flag), 2) AS hallucination_rate_pct,
    ROUND(100.0 * AVG(helpful_flag), 2) AS helpful_rate_pct,
    ROUND(AVG(user_rating), 2) AS average_rating,
    ROUND(AVG(response_time_sec), 2) AS average_response_seconds
FROM ai_interactions
GROUP BY model
ORDER BY average_accuracy DESC;

-- Use-case comparison
SELECT
    use_case,
    COUNT(*) AS interactions,
    ROUND(AVG(accuracy_score), 2) AS average_accuracy,
    ROUND(100.0 * AVG(hallucination_flag), 2) AS hallucination_rate_pct,
    ROUND(100.0 * AVG(helpful_flag), 2) AS helpful_rate_pct,
    ROUND(AVG(user_rating), 2) AS average_rating
FROM ai_interactions
GROUP BY use_case
ORDER BY hallucination_rate_pct DESC;

-- Basic data-quality checks
SELECT
    COUNT(*) AS row_count,
    COUNT(DISTINCT interaction_id) AS unique_ids,
    COUNT(*) FILTER (WHERE date IS NULL) AS missing_dates,
    COUNT(*) FILTER (WHERE accuracy_score NOT BETWEEN 0 AND 100) AS invalid_accuracy,
    COUNT(*) FILTER (WHERE user_rating NOT BETWEEN 1 AND 5) AS invalid_ratings,
    COUNT(*) FILTER (WHERE hallucination_flag NOT IN (0, 1) OR helpful_flag NOT IN (0, 1)) AS invalid_flags
FROM ai_interactions;

-- Records requiring human review (synthetic labels)
SELECT *
FROM ai_interactions
WHERE hallucination_flag = 1 OR accuracy_score < 60
ORDER BY hallucination_flag DESC, accuracy_score ASC;
