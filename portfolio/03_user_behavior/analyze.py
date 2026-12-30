from pathlib import Path
import pandas as pd
from statsmodels.stats.proportion import proportions_ztest

BASE = Path(__file__).parent
df = pd.read_csv(BASE / "data" / "product_events.csv")
print("Rows:", len(df), "Users:", df.user_id.nunique(),
      "Missing cells:", int(df.isna().sum().sum()))
print("\nFeature adoption (% of events)")
print(df.feature_name.value_counts(normalize=True).mul(100).round(1))
print("\nEngagement by plan")
print(df.groupby("plan_type").agg(
    users=("user_id", "nunique"),
    events=("event_id", "count"),
    avg_minutes=("session_minutes", "mean"),
    key_action_rate=("key_action_completed", "mean")
).round(3))
summary = df.groupby("experiment_variant").key_action_completed.agg(["sum", "count", "mean"])
print("\nExperiment summary")
print(summary.round(4))
counts = summary["sum"].astype(int).to_numpy()
sizes = summary["count"].astype(int).to_numpy()
stat, p_value = proportions_ztest(counts, sizes, alternative="two-sided")
control = summary.loc["Control", "mean"]
treatment = summary.loc["Treatment", "mean"]
print({
    "absolute_lift_pp": round((treatment - control) * 100, 2),
    "relative_lift_pct": round((treatment / control - 1) * 100, 2),
    "z_stat": round(float(stat), 3),
    "p_value": round(float(p_value), 5)
})
