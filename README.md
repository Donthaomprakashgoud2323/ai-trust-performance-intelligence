# AI Trust & Performance Intelligence Platform

A portfolio project that demonstrates how an AI product team can monitor answer quality, reliability, speed and user experience. It uses 500 **synthetic** AI interaction records and combines Excel, SQL, Power BI and product analysis.

## Business problem
AI teams need to understand whether responses are accurate, trustworthy, useful and fast. A single metric is not enough. This project builds a KPI monitoring prototype and converts the analysis into product recommendations.

## What is included
- `data/AI_Interactions_500_Simulated.csv`: 500 synthetic interaction records.
- `sql/analysis.sql`: PostgreSQL table and starter analysis queries.
- `sql/advanced_analysis.sql`: model, use-case, sentiment, prompt-category and review-queue queries.
- `powerbi/measures.dax`: reusable KPI measures.
- `powerbi/report-layout.md`: report layout.
- `powerbi/dashboard-build-guide.md`: step-by-step Power BI build instructions.
- `powerbi/power-query.m`: Power Query starter.
- `docs/data-dictionary.md`: field definitions.
- `docs/project-brief.md`: problem, objective and limitations.
- `docs/analysis-playbook.md`: end-to-end analysis workflow.
- `docs/excel-analysis-guide.md`: beginner Excel walkthrough.
- `docs/insights-and-recommendations.md`: measured findings and product actions.
- `docs/interview-preparation.md`: project explanation and interview Q&A.
- `docs/interview-notes.md`: short interview talking points.

## Key results from the synthetic dataset
| KPI | Result |
|---|---:|
| Interactions | 500 |
| Average accuracy score | 77.65 / 100 |
| Hallucination-labelled rate | 9.0% |
| Average response time | 4.01 seconds |
| Helpful-labelled rate | 35.2% |
| Average user rating | 2.89 / 5 |
| Negative feedback share | 42.8% |

These results are calculated from the sample CSV and are not real production AI performance.

## Quick start
1. Download or clone this repository.
2. Import the CSV into Excel or Power BI.
3. Follow `docs/excel-analysis-guide.md` for Excel checks and PivotTables.
4. Follow `sql/analysis.sql` and `sql/advanced_analysis.sql` after loading the data into PostgreSQL.
5. Follow `powerbi/dashboard-build-guide.md` to build the report pages and measures.
6. Use `docs/interview-preparation.md` to practise explaining the business problem, metrics, findings, recommendations and limitations.

## Skills demonstrated
Product analytics, KPI definition, data quality checks, Excel, SQL, Power BI, AI quality concepts, stakeholder communication and product recommendations.

## Data and evaluation disclaimer
Every record is synthetic. Accuracy, helpfulness, sentiment and hallucination labels are simulated examples, not validated judgments about real model outputs or real users. Do not claim production impact or a real model benchmark. In a real product, use a representative human-reviewed gold evaluation set, clear annotation guidelines, severity levels and ongoing monitoring.


## Additional portfolio case studies

See the [AI Product Analyst portfolio](portfolio/README.md) for three case studies covering AI trust metrics, e-commerce conversion analytics, and user behaviour/A/B testing. The portfolio includes Python analysis scripts, PostgreSQL queries, KPI definitions and Power BI measure examples. Its supplementary datasets are supplied separately in the portfolio ZIP and must be copied into each project's `data/` folder before running the scripts.
