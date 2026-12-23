# Analysis Playbook

## Goal
Use the 500-row synthetic dataset to demonstrate a repeatable AI product analytics workflow.

## Step 1: Validate the source
Confirm 500 records, 14 columns, unique interaction IDs, valid dates, accuracy scores from 0 to 100, ratings from 1 to 5, and binary flags containing only 0 or 1.

## Step 2: Define the product questions
- Are answers accurate?
- How often are hallucination labels present?
- Are responses fast enough?
- Do users find responses helpful?
- Which models, use cases or prompt categories need review?
- Do ratings and sentiment tell a consistent story?

## Step 3: Calculate the KPI scorecard
Use the DAX measures and SQL queries in this repository. Always state the denominator and time period when reporting a rate. Do not treat synthetic labels as ground truth.

## Step 4: Segment the results
Compare model, product, use case, prompt category and feedback sentiment. Check sample sizes before interpreting differences. Avoid ranking models using one KPI.

## Step 5: Turn findings into actions
Prioritise low-accuracy or hallucination-labelled records for human review. Investigate low helpfulness and poor ratings by use case. Check response latency alongside user outcomes rather than treating speed as the only goal.

## Step 6: Communicate limitations
This dataset is simulated. It cannot establish real model accuracy, safety, customer satisfaction or business impact. A production evaluation needs representative real tasks, gold references, reviewer guidance, severity labels, inter-rater checks and ongoing monitoring.

## Deliverables
- Excel quality checks and PivotTables
- SQL KPI and segmentation queries
- Power BI four-page dashboard
- Written findings, product recommendations and interview explanation
