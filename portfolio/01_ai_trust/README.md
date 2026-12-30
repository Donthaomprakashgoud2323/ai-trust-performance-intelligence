# 1. AI Trust & Performance Intelligence

![AI Trust dashboard concept](images/ai-trust-dashboard.svg)

*Illustrative design preview only. This is not a Power BI screenshot, and the displayed KPI values are placeholders.*

**Business question:** How do AI models compare on answer quality, hallucination labels, user satisfaction, response speed and cost?

**Dataset:** 500 simulated AI interactions: [download CSV](../../data/AI_Interactions_500_Simulated.csv).

## KPIs
- Average accuracy score
- Hallucination-labelled rate
- Average user rating
- Average response time
- Average cost per interaction
- Escalation rate

## Files
- `sql/analysis.sql`: model and use-case comparisons.
- [Power BI build guide](../../powerbi/dashboard-build-guide.md)
- [Power BI DAX measures](../../powerbi/measures.dax)
- [Data dictionary](../../docs/data-dictionary.md)
- [Analysis and recommendations](../../docs/insights-and-recommendations.md)

## Recommended report pages
1. Executive overview with KPI cards.
2. Model comparison for accuracy, satisfaction, latency and cost.
3. Use-case risk analysis with hallucination-labelled rate.

## Product thinking
Do not optimize only for accuracy. Compare quality with user satisfaction, speed and cost. Prioritize high-risk use cases for review and investigate low-rating patterns.

All records and labels are simulated. Hallucination labels are not independently validated evaluations of real AI responses.
