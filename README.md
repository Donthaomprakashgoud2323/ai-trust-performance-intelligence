# AI Trust & Performance Intelligence Platform

A portfolio analytics project that monitors AI product quality, reliability, speed, and user experience using a simulated dataset of 500 AI interactions.

## Project goals
- Monitor answer accuracy and hallucination flags.
- Track response latency and helpfulness.
- Compare AI models, products, and use cases.
- Turn quality signals into product recommendations.

## Repository structure
- `data/AI_Interactions_500_Simulated.csv`: 500 synthetic interaction records.
- `sql/analysis.sql`: PostgreSQL schema and analysis queries.
- `powerbi/measures.dax`: KPI measures for Power BI.
- `powerbi/report-layout.md`: suggested report pages and visuals.
- `powerbi/power-query.m`: Power Query starter.
- `docs/data-dictionary.md`: field definitions and limitations.
- `docs/project-brief.md`: problem, approach, insights, and recommendations.

## Quick start
1. Import the CSV into Excel or Power BI.
2. In Power BI, set data types: date as Date, flags as Whole Number, scores as Whole Number, response time as Decimal Number.
3. Add measures from `powerbi/measures.dax`.
4. Build visuals following `powerbi/report-layout.md`.
5. Run SQL queries in `sql/analysis.sql` after loading the CSV into PostgreSQL.

## Important data note
All records are **simulated** for portfolio and learning purposes. Accuracy and hallucination labels are synthetic and are not validated evaluations of any real AI model. Do not present the results as real production performance.

## Skills demonstrated
Product analytics, KPI design, data cleaning, Excel, SQL, Power BI, AI quality concepts, insight communication, and product recommendations.
