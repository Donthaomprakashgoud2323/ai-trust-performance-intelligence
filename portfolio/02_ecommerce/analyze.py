from pathlib import Path
import pandas as pd

BASE = Path(__file__).parent
df = pd.read_csv(BASE / "data" / "ecommerce_sessions.csv")

print("Rows:", len(df), "Missing cells:", int(df.isna().sum().sum()))
print("Overall:", {
    "sessions": len(df),
    "users": df.user_id.nunique(),
    "cart_rate": round(df.added_to_cart.mean(), 3),
    "conversion_rate": round(df.purchased.mean(), 3),
    "revenue": round(df.revenue_usd.sum(), 2),
    "AOV": round(df.loc[df.purchased.eq(1), "revenue_usd"].mean(), 2)
})
print("\nBy channel")
print(df.groupby("acquisition_channel").agg(
    sessions=("session_id", "count"),
    conversion=("purchased", "mean"),
    revenue=("revenue_usd", "sum"),
    orders=("purchased", "sum")
).round(3))
print("\nBy device")
print(df.groupby("device").agg(
    sessions=("session_id", "count"),
    conversion=("purchased", "mean"),
    revenue=("revenue_usd", "sum")
).round(3))
