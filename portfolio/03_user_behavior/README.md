# 3. User Behaviour & Product Growth Analytics

![User behaviour dashboard concept](images/user-behaviour-dashboard.svg)

*Illustrative design preview only. This is not a Power BI screenshot, and the displayed KPI values are placeholders.*

**Business question:** Which product features are used, how engaged are users, and does a product change improve a key action?

**Dataset:** 1,500 simulated product events in `data/product_events.csv`.

## KPIs
- Total events and unique users
- Active users in the sample
- Events per user
- Feature usage share
- Average session minutes
- Key-action completion rate

## A/B testing
Compare the Control and Treatment key-action rates. Report group sample sizes, absolute percentage-point lift and a two-proportion significance test using a calculator or an approved statistics tool. Do not claim a treatment works based on a higher rate alone.

## Files
- `sql/analysis.sql`: PostgreSQL queries.
- `powerbi/measures.dax`: Power BI measures.
- `powerbi/dashboard-guide.md`: beginner dashboard steps.

This sample does not contain complete daily user histories, so reliable 7-day/30-day retention and churn cannot be calculated. All data is simulated.
