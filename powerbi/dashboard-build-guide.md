# Power BI Dashboard Build Guide

## 1. Load the data

1. Open Power BI Desktop.
2. Select **Get data → Text/CSV**.
3. Import `data/AI_Interactions_500_Simulated.csv`.
4. Rename the table to `AI_Interactions`.
5. In Power Query, set:
   - `interaction_id`, `product`, `model`, `use_case`, `prompt_category`, `feedback_sentiment`: Text
   - `date`: Date
   - `response_time_sec`: Decimal number
   - `accuracy_score`, `user_rating`, `prompt_tokens`, `response_tokens`: Whole number
   - `hallucination_flag`, `helpful_flag`: Whole number if stored as 0/1, otherwise True/False
6. Select **Close & Apply**.

## 2. Create core measures

Create these measures from Modeling → New measure. If the CSV flags are 0/1, use the numeric measures below.

```DAX
Total Interactions = COUNTROWS(AI_Interactions)

Average Accuracy = AVERAGE(AI_Interactions[accuracy_score])

Hallucination Count = SUM(AI_Interactions[hallucination_flag])

Hallucination Rate =
DIVIDE([Hallucination Count], [Total Interactions], 0)

Helpful Count = SUM(AI_Interactions[helpful_flag])

Helpful Rate =
DIVIDE([Helpful Count], [Total Interactions], 0)

Average Response Time (sec) =
AVERAGE(AI_Interactions[response_time_sec])

Average User Rating =
AVERAGE(AI_Interactions[user_rating])

Negative Feedback Count =
CALCULATE(
    [Total Interactions],
    AI_Interactions[feedback_sentiment] = "Negative"
)

Negative Feedback Rate =
DIVIDE([Negative Feedback Count], [Total Interactions], 0)
```

Format Hallucination Rate, Helpful Rate and Negative Feedback Rate as Percentage. Do not multiply by 100 if using Percentage formatting.

If the flag columns are Boolean, replace SUM with COUNTROWS + CALCULATE using the flag = TRUE() filter.

## 3. Build report pages

### Page 1: Executive Overview
- KPI cards: Total Interactions, Average Accuracy, Hallucination Rate, Helpful Rate, Average Response Time, Average User Rating.
- Line chart: interactions by date.
- Bar chart: average accuracy by model.
- Bar chart: hallucination rate by use case.
- Slicers: date, model, use case and product.

### Page 2: Model Comparison
- Matrix: model, interactions, accuracy, hallucination rate, helpful rate, average rating and latency.
- Clustered bar chart: accuracy and helpful rate by model.
- Scatter chart: average accuracy vs average rating by model.
- Add a note that this is simulated data.

### Page 3: User Experience
- Donut chart: feedback sentiment.
- Bar chart: average rating by use case.
- Bar chart: helpful rate by use case.
- Table: interaction ID, use case, model, rating, sentiment and response time.

### Page 4: Quality Review
- Table of hallucination-flagged records.
- Slicers for model, use case and prompt category.
- Bar chart: hallucination rate by prompt category.
- Include a field for reviewer notes in a future production version.

## 4. Design rules

- Keep a consistent layout and readable labels.
- Use the same percentage format across all percentage measures.
- Add descriptive titles and units.
- Avoid overcrowding the page with visuals.
- Add a visible disclaimer: "Synthetic portfolio data. Not production AI performance."

## 5. Validation checklist

- Confirm the row count is 500.
- Confirm interaction_id is unique.
- Check that ratings are between 1 and 5.
- Check accuracy scores are between 0 and 100.
- Check flags contain only valid 0/1 or Boolean values.
- Reconcile dashboard totals against SQL results.
