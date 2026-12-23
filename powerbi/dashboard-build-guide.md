# Power BI Dashboard Build Guide

## 1. Connect to the dataset

1. Open Power BI Desktop.
2. Select **Home > Transform data > New Source > Blank Query**.
3. Open **Advanced Editor**.
4. Paste the complete code from [power-query.m](power-query.m).
5. Select **Done**. Rename the query/table to `AI_Interactions`.
6. Select **Close & Apply**.

The query reads the CSV from this repository's public raw URL. If you prefer a local copy, replace the Web.Contents source with File.Contents and your local CSV path.

## 2. Confirm data types

- Text: interaction_id, product, model, use_case, prompt_category, feedback_sentiment
- Date: date
- Decimal: response_time_sec
- Whole number: accuracy_score, hallucination_flag, helpful_flag, user_rating, prompt_tokens, response_tokens

Both flag columns are numeric 0/1, not Boolean.

## 3. Add measures

Open [measures.dax](measures.dax). Create each measure using **Modeling > New measure**. The table name must be `AI_Interactions`.

Format:
- Hallucination Rate, Helpful Rate, Negative Feedback Rate and Positive Feedback Rate: Percentage, 1 decimal place.
- Average Accuracy: Decimal number, 1 decimal place.
- Average Response Time (sec): Decimal number, 2 decimal places.
- Average User Rating: Decimal number, 2 decimal places.
- Count measures: Whole number.

## 4. Build four report pages

### Page 1: Executive Overview
- KPI cards: Total Interactions, Average Accuracy, Hallucination Rate, Helpful Rate, Average Response Time, Average User Rating.
- Line chart: date (month) vs Total Interactions.
- Bar chart: Average Accuracy by model.
- Bar chart: Hallucination Rate by use_case.
- Slicers: date, product, model and use_case.

### Page 2: Model Comparison
- Matrix: model, Total Interactions, Average Accuracy, Hallucination Rate, Helpful Rate, Average User Rating and Average Response Time.
- Scatter chart: Average Accuracy (X) vs Average User Rating (Y), model as details.
- Add a note that all data is synthetic.

### Page 3: User Experience
- Donut chart: feedback_sentiment by interaction count.
- Bar chart: Average User Rating by use_case.
- Bar chart: Helpful Rate by use_case.
- Table: interaction_id, use_case, model, user_rating, feedback_sentiment and response_time_sec.

### Page 4: Quality Review
- Table filtered to hallucination_flag = 1 OR accuracy_score < 60.
- Slicers: model, use_case and prompt_category.
- Bar chart: Hallucination Rate by prompt_category.
- Add a reviewer-notes field only in a future real-data workflow.

## 5. Apply the theme and finish

1. Select **View > Browse for themes** and import [theme.json](theme.json).
2. Use clear page titles, consistent number formats and readable labels.
3. Add this disclaimer visibly: **Synthetic portfolio data. Not production AI performance.**
4. Avoid 3D charts and crowded visuals.

## 6. Validate before publishing

- Total row count must be 500.
- interaction_id must be unique.
- accuracy_score must be between 0 and 100.
- user_rating must be between 1 and 5.
- Both flags must contain only 0 or 1.
- Reconcile dashboard totals against the SQL KPI query.

## Important

The Power Query source uses a public GitHub raw URL. Anyone with access to the report can refresh from that source. Do not use this pattern for private or sensitive datasets.
