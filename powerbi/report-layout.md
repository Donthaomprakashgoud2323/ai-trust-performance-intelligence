# Power BI Report Layout

Use a 16:9 canvas and the repository theme in theme.json. Keep the synthetic-data disclaimer visible on every page.

## Page 1: Executive Overview
- KPI cards: Total Interactions, Average Accuracy, Hallucination Rate, Helpful Rate, Average Response Time, Average User Rating.
- Line chart: interactions by month.
- Bar chart: average accuracy by model.
- Bar chart: hallucination rate by use case.
- Slicers: date, product, model, use case.

## Page 2: Model Comparison
- Matrix: model, interactions, accuracy, hallucination rate, helpful rate, rating and latency.
- Scatter: average accuracy vs average rating, model as details.
- Use a balanced scorecard. Do not choose a model using accuracy alone.

## Page 3: User Experience
- Donut: interaction count by feedback sentiment.
- Bar charts: average rating and helpful rate by use case.
- Detail table: interaction ID, use case, model, rating, sentiment and response time.

## Page 4: Quality Review
- Detail table filtered to hallucination_flag = 1 or accuracy_score < 60.
- Bar chart: hallucination rate by prompt category.
- Slicers: model, use case and prompt category.
- Include a note that labels are simulated and require human validation in a real product.
