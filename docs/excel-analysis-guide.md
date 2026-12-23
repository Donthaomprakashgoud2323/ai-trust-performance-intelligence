# Beginner Excel Analysis Guide

## 1. Import and format

1. Open Excel.
2. Select Data → From Text/CSV.
3. Import `data/AI_Interactions_500_Simulated.csv`.
4. Convert the data range to a Table using Ctrl+T.
5. Name the table `AI_Interactions`.
6. Check dates, numeric fields and flags. Remove blank rows and check duplicate interaction IDs.

## 2. Useful formulas

Assuming the table is named AI_Interactions:

- Total interactions: `=COUNTA(AI_Interactions[interaction_id])`
- Average accuracy: `=AVERAGE(AI_Interactions[accuracy_score])`
- Hallucination rate: `=AVERAGE(AI_Interactions[hallucination_flag])`
- Helpful rate: `=AVERAGE(AI_Interactions[helpful_flag])`
- Average response time: `=AVERAGE(AI_Interactions[response_time_sec])`
- Average rating: `=AVERAGE(AI_Interactions[user_rating])`
- Negative feedback count: `=COUNTIF(AI_Interactions[feedback_sentiment],"Negative")`

Format the two rate formulas as Percentage if the flags are 0/1.

## 3. PivotTables to create

1. Model comparison: Rows = model; Values = average accuracy_score, average hallucination_flag, average helpful_flag, average user_rating and average response_time_sec.
2. Use-case comparison: Rows = use_case; Values = count of interaction_id and averages of accuracy, hallucination flag, helpful flag and rating.
3. Sentiment summary: Rows = feedback_sentiment; Values = count of interaction_id.
4. Prompt category review: Rows = prompt_category; Values = average hallucination_flag and average accuracy_score.

## 4. What to explain

Excel was used to inspect data quality, calculate basic KPIs and compare groups with PivotTables. SQL was then used for repeatable queries, and Power BI was used to present the findings interactively.

All records are synthetic and are intended for portfolio practice only.
