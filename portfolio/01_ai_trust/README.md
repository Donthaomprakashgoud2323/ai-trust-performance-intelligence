# 1. AI Trust & Performance Intelligence

**Business question:** Is the most accurate model also the model users prefer, and which use cases create the greatest risk?

**Dataset:** 500 synthetic AI interaction records. Put `ai_interactions.csv` in this folder's `data/` directory.

**KPIs:** average accuracy, hallucination-labelled rate, average user rating, response time, average cost and escalation rate.

**Analysis workflow:** validate missing values and ranges; compare models; segment by use case; inspect accuracy/satisfaction trade-offs; recommend operational controls.

## Power BI report pages
1. Executive KPI cards and model comparison.
2. Use-case risk matrix.
3. Latency/cost comparison and rating analysis.

## DAX examples
```DAX
Avg Accuracy = AVERAGE(ai_interactions[accuracy_score])
Hallucination Rate = DIVIDE(SUM(ai_interactions[hallucination_flag]), COUNTROWS(ai_interactions))
Avg User Rating = AVERAGE(ai_interactions[user_rating])
Avg Response Time = AVERAGE(ai_interactions[response_time_sec])
Avg Cost = AVERAGE(ai_interactions[cost_usd])
Escalation Rate = DIVIDE(SUM(ai_interactions[escalated_flag]), COUNTROWS(ai_interactions))
```

**Product recommendation:** apply stronger human review to high-risk use cases; classify low-rating reasons; monitor quality, satisfaction, latency and cost together. Do not optimize accuracy alone.

All records and labels are synthetic. They are not validated model evaluations or production outcomes.
