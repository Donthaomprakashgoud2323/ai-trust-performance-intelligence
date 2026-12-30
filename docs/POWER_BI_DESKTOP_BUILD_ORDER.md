# Power BI Desktop: Complete Dashboard Build Order

This guide walks through all three portfolio dashboards in the correct order. Build the reports in **Power BI Desktop** and save each as a separate `.pbix` file.

> **Data notice:** All three CSV datasets are simulated. Treat every KPI and finding as a portfolio exercise, not real company performance.

## Build order

1. AI Trust & Performance Intelligence (main portfolio dashboard)
2. E-commerce Product Analytics
3. User Behaviour & Product Growth

For each project, follow the same workflow: import CSV → clean data → check data types → create DAX measures → build visuals → add slicers → format → validate → save.

---

# 1. AI Trust & Performance Intelligence

**Dataset:** [AI_Interactions_500_Simulated.csv](../data/AI_Interactions_500_Simulated.csv)  
**Existing resources:** [DAX measures](../powerbi/measures.dax) · [SQL analysis](../sql/analysis.sql) · [Data dictionary](data-dictionary.md)

## Step 1. Import the CSV

1. Open Power BI Desktop.
2. Select **Home → Get data → Text/CSV**.
3. Select `AI_Interactions_500_Simulated.csv`.
4. In the preview window, select **Transform Data** (do not immediately load).
5. In Power Query, rename the query to `AI_Interactions`.

## Step 2. Clean and set data types

Check these fields and types:

| Column | Data type |
|---|---|
| interaction_id | Text |
| date | Date |
| product, model, use_case, prompt_category | Text |
| response_time_sec | Decimal number |
| accuracy_score | Whole number |
| hallucination_flag, helpful_flag | Whole number |
| user_rating | Whole number |
| feedback_sentiment | Text |
| prompt_tokens, response_tokens | Whole number |

Check for blank IDs, duplicate interaction IDs, errors and unexpected categories. Keep the two flag columns as numeric 0/1. Select **Home → Close & Apply**.

## Step 3. Create DAX measures

1. Select the `AI_Interactions` table in the Data pane.
2. Open **Modeling → New measure**.
3. Open [powerbi/measures.dax](../powerbi/measures.dax).
4. Copy and create each measure separately. Do not paste the whole file into one measure.
5. Format rate measures as Percentage; accuracy as a number; response time and rating to 2 decimal places; counts as whole numbers.

## Step 4. Build report pages and visuals

### Page 1 — Executive Overview

| Visual | Field assignment |
|---|---|
| Card | Total Interactions |
| Card | Average Accuracy |
| Card | Hallucination Rate |
| Card | Helpful Rate |
| Card | Average Response Time (sec) |
| Card | Average User Rating |
| Line chart | X-axis: date (Month); Y-axis: Total Interactions |
| Clustered bar chart | Y-axis: model; X-axis: Average Accuracy |
| Clustered bar chart | Y-axis: use_case; X-axis: Hallucination Rate |

Add slicers for **date, product, model and use_case**.

### Page 2 — Model Comparison

| Visual | Field assignment |
|---|---|
| Matrix | Rows: model; Values: Total Interactions, Average Accuracy, Hallucination Rate, Helpful Rate, Average User Rating, Average Response Time |
| Scatter chart | X-axis: Average Accuracy; Y-axis: Average User Rating; Details: model |

Sort the matrix by Average Accuracy or Hallucination Rate. Add a note that labels and records are simulated.

### Page 3 — User Experience

| Visual | Field assignment |
|---|---|
| Donut chart | Legend: feedback_sentiment; Values: Total Interactions |
| Bar chart | Y-axis: use_case; X-axis: Average User Rating |
| Bar chart | Y-axis: use_case; X-axis: Helpful Rate |
| Table | interaction_id, use_case, model, user_rating, feedback_sentiment, response_time_sec |

Add slicers for model and use_case if space allows.

### Page 4 — Quality Review

| Visual | Field assignment |
|---|---|
| Card | Review Queue Count |
| Table | interaction_id, date, model, use_case, prompt_category, accuracy_score, hallucination_flag, user_rating |
| Bar chart | Y-axis: prompt_category; X-axis: Hallucination Rate |

Select the table and add a visual-level filter: **hallucination_flag is 1 OR accuracy_score is less than 60**. If the filter pane cannot express the OR condition clearly, create a calculated flag or use the supplied Review Queue Count as the summary and filter the table using both conditions carefully.

Add slicers for model, use_case and prompt_category.

## Step 5. Format and validate

- Use a 16:9 report canvas and consistent page titles.
- Keep KPI cards aligned in one row or two neat rows.
- Use readable labels, consistent decimal places and restrained colours.
- Do not use 3D charts or excessive pie/donut charts.
- Add this visible note: **Synthetic portfolio data. Not production AI performance.**
- Confirm 500 rows, unique interaction IDs, accuracy from 0–100, rating from 1–5 and flags containing only 0 or 1.
- Compare dashboard totals with the SQL analysis.

Save as `AI_Trust_Performance.pbix`.

---

# 2. E-commerce Product Analytics

**Dataset:** [ecommerce_sessions.csv](../portfolio/02_ecommerce/data/ecommerce_sessions.csv)  
**Existing resources:** [DAX measures](../portfolio/02_ecommerce/powerbi/measures.dax) · [SQL analysis](../portfolio/02_ecommerce/sql/analysis.sql)

## Step 1. Import and clean

1. Select **Home → Get data → Text/CSV**.
2. Select `ecommerce_sessions.csv` and choose **Transform Data**.
3. Rename the query to `ecommerce_sessions`.
4. Set `session_id` and `user_id` to Whole Number; `event_date` to Date; `revenue_usd` to Decimal Number; `page_views` and `session_duration_sec` to Whole Number; `added_to_cart` and `purchased` to Whole Number; remaining categories to Text.
5. Check duplicate session IDs, blanks and flag values (0/1). Select **Close & Apply**.

## Step 2. Create measures

Create each measure from [portfolio/02_ecommerce/powerbi/measures.dax](../portfolio/02_ecommerce/powerbi/measures.dax) separately. Format Conversion Rate and Add To Cart Rate as Percentage; Revenue and Average Order Value as Currency (USD); counts as Whole Number.

## Step 3. Build report pages

### Page 1 — Business Overview

- Cards: Sessions, Orders, Conversion Rate, Revenue, Average Order Value.
- Line chart: event_date by Revenue.
- Bar chart: Revenue by product_category.
- Slicers: event_date, acquisition_channel, device.

### Page 2 — Conversion Analysis

- Bar chart: Conversion Rate by acquisition_channel.
- Bar chart: Add To Cart Rate by device.
- Column chart: Orders by product_category.
- Table: acquisition_channel, device, Sessions, Orders, Conversion Rate.

### Page 3 — Revenue & Engagement

- Bar chart: Revenue by product_category.
- Bar chart: Revenue by device.
- Scatter chart: session_duration_sec vs page_views; use session_id as the detail identifier if needed.
- Cards: Revenue Per Session and Average Order Value.

Save as `Ecommerce_Product_Analytics.pbix`. Add the visible note **Synthetic e-commerce session data**.

---

# 3. User Behaviour & Product Growth

**Dataset:** [product_events.csv](../portfolio/03_user_behavior/data/product_events.csv)  
**Existing resources:** [DAX measures](../portfolio/03_user_behavior/powerbi/measures.dax) · [SQL analysis](../portfolio/03_user_behavior/sql/analysis.sql)

## Step 1. Import and clean

1. Select **Home → Get data → Text/CSV**.
2. Select `product_events.csv` and choose **Transform Data**.
3. Rename the query to `product_events`.
4. Set `event_id` and `user_id` to Whole Number; `event_date` to Date; `session_minutes` to Decimal Number; `key_action_completed` and `active_day_flag` to Whole Number; `feature_name`, `plan_type` and `experiment_variant` to Text.
5. Check duplicate event IDs, blank user IDs and binary flags (0/1). Select **Close & Apply**.

## Step 2. Create measures

Create each measure from [portfolio/03_user_behavior/powerbi/measures.dax](../portfolio/03_user_behavior/powerbi/measures.dax) separately. Format Key Action Rate as Percentage, Average Session Minutes to 1 decimal place and counts as Whole Number.

## Step 3. Build report pages

### Page 1 — Product Engagement Overview

- Cards: Total Events, Active Users, Unique Users, Events Per User, Key Action Rate, Average Session Minutes.
- Bar chart: Total Events by feature_name.
- Bar chart: Unique Users by plan_type.
- Line chart: event_date by Total Events.
- Slicers: event_date, plan_type, feature_name.

### Page 2 — Feature Adoption

- Bar chart: Unique Users by feature_name.
- Bar chart: Events Per User by feature_name.
- Matrix: Rows: feature_name; Columns: plan_type; Values: Total Events and Unique Users.
- Slicers: plan_type and event_date.

### Page 3 — Experiment Review

- Clustered column chart: Key Action Rate by experiment_variant.
- Table or matrix: experiment_variant, Unique Users, Total Events, Key Action Rate.
- Add a text note showing the sample size for each variant and the absolute percentage-point difference.

**Important:** A higher observed rate alone does not prove statistical significance or causality. This simulated event dataset does not establish a real product launch decision or complete 7-day/30-day retention.

Save as `User_Behaviour_Product_Growth.pbix`. Add the visible note **Synthetic product event data**.

---

# Final quality checklist

Before adding a dashboard screenshot to GitHub:

- [ ] All three CSVs imported successfully.
- [ ] Data types and quality checks completed.
- [ ] DAX measures created individually and formatted correctly.
- [ ] Visuals use the field assignments listed above.
- [ ] Slicers filter the expected visuals.
- [ ] KPI totals reconciled with SQL.
- [ ] Synthetic-data disclaimer is visible.
- [ ] Each report saved as a working `.pbix` file.
- [ ] Screenshots captured from the actual Power BI Desktop report, not from the SVG concept previews.

## Official Microsoft learning references

- [Get started with Power BI Desktop](https://learn.microsoft.com/power-bi/fundamentals/desktop-getting-started)
- [End-to-end Power BI tutorial](https://learn.microsoft.com/power-bi/create-reports/tutorial-end-to-end-power-bi)
- [Dimensional model to report tutorial](https://learn.microsoft.com/power-bi/create-reports/desktop-dimensional-model-report)
