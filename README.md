# AI Trust & Performance Intelligence Platform

A beginner-friendly AI product analytics portfolio built with **Excel, SQL and Power BI**. The repository contains three case studies using simulated data.

## Dashboard previews

### AI Trust & Performance
![AI Trust dashboard concept](portfolio/01_ai_trust/images/ai-trust-dashboard.svg)

### E-commerce Product Analytics
![E-commerce dashboard concept](portfolio/02_ecommerce/images/ecommerce-dashboard.svg)

### User Behaviour & Product Growth
![User behaviour dashboard concept](portfolio/03_user_behavior/images/user-behaviour-dashboard.svg)

> These are illustrative dashboard design previews, not screenshots from Power BI. KPI values shown in the previews are placeholders and are not calculated project findings. Build the actual reports in Power BI Desktop using the supplied CSV files before presenting them as completed dashboards.

## Portfolio projects
1. [AI Trust & Performance](portfolio/01_ai_trust/README.md): AI response quality, hallucination labels, satisfaction, latency and cost.
2. [E-commerce Product Analytics](portfolio/02_ecommerce/README.md): customer sessions, conversion, revenue, channels and devices.
3. [User Behaviour & Product Growth](portfolio/03_user_behavior/README.md): feature adoption, engagement and an illustrative A/B test.

## Data files
- [500 AI interactions](data/AI_Interactions_500_Simulated.csv)
- [1,000 e-commerce sessions](portfolio/02_ecommerce/data/ecommerce_sessions.csv)
- [1,500 product events](portfolio/03_user_behavior/data/product_events.csv)

## Tools demonstrated
- **Excel:** data checks, filters, PivotTables and charts.
- **SQL:** SELECT, WHERE, GROUP BY, JOIN, CASE and CTE.
- **Power BI:** Power Query, DAX measures, KPI cards, charts and slicers.
- **Product analytics:** conversion, engagement, satisfaction, quality, latency, cost and experiment interpretation.

## Power BI Desktop build instructions

Follow the [complete Power BI Desktop build order](docs/POWER_BI_DESKTOP_BUILD_ORDER.md) to create all three reports. It includes import steps, Power Query data types, DAX measures, exact visual field assignments, page layouts, slicers, validation checks and save-file names.

## Start here
1. Open the project README.
2. Download its CSV dataset.
3. Follow the SQL queries in the project's `sql/` folder.
4. Follow the Power BI dashboard guide and create the report in Power BI Desktop.
5. Write down the actual results you calculate and the product recommendation they support.

## Data disclaimer
All three datasets are simulated for learning and portfolio demonstration. They are not real customer, employee or production AI records. Do not describe the results as real company impact. The repository contains Power BI measures and dashboard instructions, not finished `.pbix` files.
