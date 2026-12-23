# Analysis Findings and Product Recommendations

## Scope and caution

The findings below are calculated from the repository's 500-row synthetic CSV. They are useful for demonstrating an analytical workflow, not for making claims about real AI products or real users.

## Overall KPI snapshot

| Metric | Result |
|---|---:|
| Interactions | 500 |
| Average accuracy score | 77.65 |
| Hallucination-labelled rate | 9.0% |
| Average response time | 4.01 sec |
| Helpful-labelled rate | 35.2% |
| Average user rating | 2.894 / 5 |
| Negative sentiment share | 42.8% |

## Model comparison

| Model | Interactions | Avg accuracy | Hallucination-labelled rate | Helpful rate | Avg rating | Avg latency |
|---|---:|---:|---:|---:|---:|---:|
| Model A | 166 | 78.6 | 8.4% | 37.3% | 2.31 | 4.01 sec |
| Model B | 167 | 77.4 | 9.6% | 34.1% | 3.51 | 4.02 sec |
| Model C | 167 | 77.0 | 9.0% | 34.1% | 2.86 | 4.00 sec |

Interpretation: Model A leads on the synthetic accuracy and hallucination indicators but has the lowest rating. Model B has the highest rating. Do not select a winner without checking the evaluation design and reviewing examples.

## Use-case comparison

| Use case | Interactions | Avg accuracy | Hallucination-labelled rate | Helpful rate | Avg rating | Avg latency |
|---|---:|---:|---:|---:|---:|---:|
| Internal Knowledge | 125 | 78.1 | 8.0% | 41.6% | 3.27 | 3.97 sec |
| Content Generation | 125 | 77.8 | 8.0% | 29.6% | 2.58 | 4.34 sec |
| Research | 125 | 77.5 | 8.0% | 29.6% | 2.89 | 4.10 sec |
| Customer Support | 125 | 77.3 | 12.0% | 40.0% | 2.83 | 3.62 sec |

## Product opportunities

### 1. Customer Support reliability
The synthetic hallucination-labelled rate is highest in Customer Support at 12%. Review the flagged support conversations, classify severity, and introduce human escalation for high-impact questions.

### 2. Content Generation experience
Content Generation has the slowest average response time (4.34 seconds) and a 29.6% helpful-labelled rate. Review prompt complexity, output length, editing burden and user expectations.

### 3. Satisfaction mismatch
Model A's average rating is 2.31 despite the highest accuracy score. Review low-rated examples and add structured feedback reasons such as incorrect, incomplete, irrelevant, unclear or too slow.

### 4. Better measurement
Add task completion, repeat usage, escalation rate, cost per successful task, response completeness and severity-weighted error rate.

## Prioritisation

Use a simple impact/effort framework:
- High impact, low effort: add reason codes to low ratings; create a weekly flagged-interaction review.
- High impact, higher effort: build a human-reviewed gold evaluation set; implement use-case-specific quality thresholds.
- Medium impact: instrument task completion and repeat usage; track cost per successful task.

## Validation plan before production

1. Define a representative sample and gold answers.
2. Create reviewer instructions for accuracy, hallucination and helpfulness.
3. Use at least two reviewers on a sample and resolve disagreements.
4. Track severity, not just whether an error occurred.
5. Compare model versions on the same evaluation set.
6. Monitor metric drift and data quality over time.
