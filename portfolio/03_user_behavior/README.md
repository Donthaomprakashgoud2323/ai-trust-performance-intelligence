# 3. User Behaviour & Product Growth Analytics

**Business question:** Which product features are used, how engaged are users, and does a product change improve a key action?

**Dataset:** 8,000 synthetic product events. Put `product_events.csv` in this folder's `data/` directory.

**KPIs:** active users, events per user, feature usage share, average session minutes and key-action completion rate.

**Data limitation:** this event-level sample does not contain a complete daily user history. Do not claim true 7-day/30-day retention or churn from it.

## A/B test
Compare key-action completion between assigned variants. Report absolute lift, relative lift, p-value and sample sizes. The included experiment is simulated, not a production experiment.

## Power BI pages
1. Engagement overview.
2. Feature adoption by plan.
3. Experiment results by variant.

## DAX examples
```DAX
Active Users = CALCULATE(DISTINCTCOUNT(product_events[user_id]), product_events[active_day_flag] = 1)
Total Users = DISTINCTCOUNT(product_events[user_id])
Events = COUNTROWS(product_events)
Events Per User = DIVIDE([Events], [Total Users])
Key Action Rate = AVERAGE(product_events[key_action_completed])
Avg Session Minutes = AVERAGE(product_events[session_minutes])
```

Only ship a variant when the effect is practically meaningful, statistically credible and does not harm guardrail metrics. Check sample-ratio balance, experiment duration and segment differences.
