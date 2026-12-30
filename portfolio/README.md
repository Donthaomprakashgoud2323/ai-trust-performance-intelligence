# Omprakash | AI Product Analyst Portfolio

Three reproducible analytics case studies using synthetic data. These projects demonstrate SQL, Python, product KPI analysis, and Power BI planning.

## Projects
1. [AI Trust & Performance](01_ai_trust/README.md): accuracy, hallucination labels, satisfaction, latency and cost.
2. [E-commerce Product Analytics](02_ecommerce/README.md): funnel, conversion, acquisition channel and revenue.
3. [User Behaviour & Product Growth](03_user_behavior/README.md): feature adoption, engagement and A/B testing.

## Important data note
All datasets are simulated for portfolio practice. They are not real company or customer records. The CSV datasets are in the downloadable portfolio ZIP shared with the project owner; place each CSV in the matching project's `data/` folder before running its analysis script.

## Run
```bash
pip install -r requirements.txt
python 01_ai_trust/analyze.py
python 02_ecommerce/analyze.py
python 03_user_behavior/analyze.py
```

SQL files use PostgreSQL. Each project README includes KPI definitions, DAX examples and decision guidance.
