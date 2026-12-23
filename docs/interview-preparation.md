# AI Trust & Performance Intelligence Platform — Interview Preparation

## 1. 60-second project explanation

"I built the AI Trust & Performance Intelligence Platform to show how an AI product team can monitor response quality, reliability, speed and user experience. I used 500 simulated AI interaction records. I cleaned and analysed the data, defined product KPIs, wrote SQL queries and designed a Power BI dashboard concept. The analysis tracks accuracy, hallucination rate, helpfulness, user rating, sentiment and response time. I then translated the findings into product recommendations, such as reviewing high-risk use cases and investigating why accuracy does not always translate into user satisfaction. The dataset is synthetic, so I present this as a portfolio prototype rather than evidence about a real AI model."

## 2. Problem statement

AI product teams need to understand whether users receive responses that are accurate, useful, trustworthy and fast. A single metric is not enough. High accuracy does not automatically mean users are satisfied, and fast responses do not guarantee useful answers.

## 3. Dataset and method

- 500 synthetic interaction records.
- Three simulated model labels and four use cases.
- Five prompt categories.
- Fields include date, product, model, use case, response time, accuracy score, hallucination flag, helpful flag, user rating, feedback sentiment and token counts.
- The analysis is descriptive. It does not prove causation or real-world model quality.

## 4. Results from this dataset

| KPI | Result |
|---|---:|
| Total interactions | 500 |
| Average accuracy score | 77.65 / 100 |
| Hallucination-labelled interactions | 9.0% |
| Average response time | 4.01 seconds |
| Helpful-labelled interactions | 35.2% |
| Average user rating | 2.89 / 5 |
| Negative feedback sentiment | 42.8% |

These are calculations from the supplied synthetic CSV. Explain that labels are simulated.

## 5. Findings worth discussing

1. Accuracy and satisfaction do not move together consistently. Model A has the highest average accuracy (78.6) and lowest hallucination-labelled rate (8.4%), but the lowest average rating (2.31/5). Model B has a lower accuracy score (77.4) but the highest rating (3.51/5). This is a useful product question: investigate tone, relevance, completeness, expectation-setting and rating-label quality before choosing a model.
2. Customer Support has the highest hallucination-labelled rate among the use cases (12%). It deserves a deeper review because incorrect support guidance can damage trust.
3. Content Generation has the slowest average response time (4.34 seconds) and a low helpful-labelled rate (29.6%). Investigate whether long outputs, prompt complexity or output quality are contributing.
4. Internal Knowledge has the highest helpful-labelled rate (41.6%) and highest average rating (3.27/5) among the use cases.
5. Reasoning, Policy and Summarization each show a 10% hallucination-labelled rate. Review representative examples and define evaluation rubrics.

## 6. Product recommendations

- Prioritise human review and a stronger evaluation set for Customer Support.
- Review low-rated Model A interactions to understand why high synthetic accuracy did not translate into high ratings.
- Investigate Content Generation latency and usefulness together.
- Add a feedback loop that captures the reason behind a low rating, not just the rating itself.
- Use a balanced model scorecard: quality, safety, latency, helpfulness, user satisfaction and operating cost.
- In production, use a human-reviewed gold dataset, consistent annotation rules, severity levels and regular sampling.

## 7. Common interview questions and sample answers

### Q: Why did you build this project?
A: I wanted to understand how an AI product team can measure product quality after users interact with it. The project combines data analysis with product decisions rather than stopping at charts.

### Q: What is an AI hallucination?
A: A hallucination is an AI-generated claim that is unsupported, fabricated or presented as fact when it is not reliable. In a real evaluation, trained reviewers need clear guidelines to label it.

### Q: Which KPIs did you select and why?
A: Accuracy and hallucination rate measure answer quality and reliability. Response time measures speed. Helpfulness, rating and sentiment indicate user experience. I use them together because no single KPI represents product quality.

### Q: What is the most important finding?
A: The gap between accuracy and user rating. Model A scores highest on the synthetic accuracy measure but lowest on rating. That tells me to investigate relevance, clarity, user expectations and evaluation quality rather than selecting a model on accuracy alone.

### Q: What would you improve next?
A: I would add severity-weighted error tracking, task-level success, repeat usage, cost per successful task, user segment analysis and reviewer confidence. I would also validate the labels with human reviewers.

### Q: How did you use SQL?
A: I used SQL to calculate overall KPIs and group performance by model, use case and prompt category. I also filtered interactions flagged for hallucinations so they could be reviewed.

### Q: Why Power BI?
A: Power BI lets stakeholders filter the metrics by model, use case, product and date. It turns raw records into a monitoring view that supports investigation and prioritisation.

### Q: What is the difference between accuracy and helpfulness?
A: Accuracy asks whether the response is correct. Helpfulness asks whether it actually solves the user's task in a useful way. A response can be factually correct but incomplete, irrelevant or difficult to use.

### Q: Can you claim that one model is best?
A: Not from this dataset alone. The data is simulated, and the metrics conflict. I would compare models on a validated evaluation set, segment by task and include safety, latency, cost and user outcomes.

### Q: What would you do if hallucination rate increased?
A: First verify that the metric and data pipeline are correct. Then segment by model, use case, prompt type and release. Review examples to identify the failure pattern, assess severity, involve the model or engineering team, and track whether the fix reduces the rate without harming other metrics.

### Q: How does your BBA background help in product analysis?
A: BBA helped me understand business objectives, customer needs and decision-making. I use analytics tools to turn those business questions into measurable KPIs and recommendations.

## 8. Honest portfolio statement

This project uses synthetic data and simulated labels. Do not say you evaluated a live production model, improved a real product, or achieved business impact. Say you designed and analysed a monitoring prototype and explain what you would validate before production.
