from pathlib import Path
import pandas as pd

BASE = Path(__file__).parent
df = pd.read_csv(BASE / "data" / "ai_interactions.csv")

print("Rows:", len(df), "Missing cells:", int(df.isna().sum().sum()))
print("Accuracy range:", df.accuracy_score.min(), df.accuracy_score.max())
print("Rating range:", df.user_rating.min(), df.user_rating.max())
print("\nOverall KPIs")
print(df.agg({
    "accuracy_score": "mean",
    "hallucination_flag": "mean",
    "user_rating": "mean",
    "response_time_sec": "mean",
    "cost_usd": "mean"
}).round(3))
print("\nBy model")
print(df.groupby("model").agg(
    interactions=("interaction_id", "count"),
    accuracy=("accuracy_score", "mean"),
    hallucination_rate=("hallucination_flag", "mean"),
    rating=("user_rating", "mean"),
    latency_sec=("response_time_sec", "mean"),
    cost_usd=("cost_usd", "mean")
).round(3))
print("\nBy use case")
print(df.groupby("use_case").agg(
    interactions=("interaction_id", "count"),
    accuracy=("accuracy_score", "mean"),
    hallucination_rate=("hallucination_flag", "mean"),
    rating=("user_rating", "mean")
).round(3))
