"""
Basic demand forecasting + error evaluation (elementary level).

Three simple methods, compared on a hold-out period:
  1. Moving average  : average of the last 3 months (flat forecast)
  2. Seasonal naive + growth : same month last year x (1 + growth)   <- the method used in Excel
  3. Linear regression : units ~ time index + month-of-year dummies (scikit-learn)

Train: Jan-2024 .. Jun-2025   Test: Jul-2025 .. Dec-2025
Errors: MAE (average units wrong) and MAPE (average % wrong).
Then the 2026 forecast (seasonal naive + growth, same as Excel) is saved to forecast_2026.csv.
Run:  python 03_forecasting.py
"""
import os, numpy as np, pandas as pd
from sklearn.linear_model import LinearRegression

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, "..", "data")

# ---------- 1. load and clean ----------
df = pd.read_csv(os.path.join(DATA, "demand_history.csv"), parse_dates=["month"])
assert df.isna().sum().sum() == 0, "missing values found"
assert not df.duplicated(["month", "product_id"]).any(), "duplicate rows found"
assert (df.units_sold > 0).all(), "non-positive demand found"
df = df.sort_values(["product_id", "month"]).reset_index(drop=True)
df["month_no"] = df.month.dt.month
df["t"] = (df.month.dt.year - 2024) * 12 + df.month.dt.month - 1     # 0..23

TEST_START = pd.Timestamp("2025-07-01")

# ---------- 2. forecasting functions (each returns predictions for the test months) ----------
def moving_average(train, test, n=3):
    return np.full(len(test), train.units_sold.tail(n).mean())

def seasonal_naive_growth(train, test):
    # growth = Jan-Jun 2025 vs Jan-Jun 2024 (the only full comparison available before the test period)
    h1_24 = train[(train.month >= "2024-01-01") & (train.month <= "2024-06-01")].units_sold.sum()
    h1_25 = train[(train.month >= "2025-01-01") & (train.month <= "2025-06-01")].units_sold.sum()
    g = h1_25 / h1_24 - 1
    last_year = train.set_index("month").units_sold
    return np.array([last_year[m - pd.DateOffset(years=1)] * (1 + g) for m in test.month])

def linear_regression(train, test):
    X = lambda d: pd.concat([d[["t"]].reset_index(drop=True),
                             pd.get_dummies(d.month_no.astype(pd.CategoricalDtype(range(1, 13))), prefix="m").astype(int).reset_index(drop=True)], axis=1)
    model = LinearRegression().fit(X(train), train.units_sold)
    return model.predict(X(test))

methods = {"Moving average (3 mo)": moving_average,
           "Seasonal naive + growth": seasonal_naive_growth,
           "Linear regression": linear_regression}

# ---------- 3. evaluate on hold-out ----------
rows = []
for pid, g in df.groupby("product_id"):
    train, test = g[g.month < TEST_START], g[g.month >= TEST_START]
    for name, fn in methods.items():
        pred = fn(train, test)
        err = test.units_sold.values - pred
        rows.append((pid, name, np.mean(np.abs(err)), np.mean(np.abs(err) / test.units_sold.values) * 100))
res = pd.DataFrame(rows, columns=["product_id", "method", "MAE", "MAPE_pct"])
summary = res.groupby("method").agg(avg_MAE=("MAE", "mean"), avg_MAPE_pct=("MAPE_pct", "mean")).round(2).sort_values("avg_MAPE_pct")
print("Hold-out evaluation (Jul-Dec 2025), average across 8 products:\n")
print(summary.to_string())
print("\nMAPE by product:\n")
print(res.pivot(index="product_id", columns="method", values="MAPE_pct").round(1).to_string())
res.to_csv(os.path.join(DATA, "..", "python", "forecast_evaluation.csv"), index=False)

# ---------- 4. 2026 forecast (same method as the Excel workbook) ----------
out = []
for pid, g in df.groupby("product_id"):
    y24 = g[g.month.dt.year == 2024].units_sold.sum()
    y25 = g[g.month.dt.year == 2025].units_sold.sum()
    growth = y25 / y24 - 1
    for _, r in g[g.month.dt.year == 2025].iterrows():
        fc = int(np.floor(r.units_sold * (1 + growth) + 0.5))      # round half up, same as Excel ROUND
        out.append((f"2026-{r.month.month:02d}-01", pid, fc))
fc = pd.DataFrame(out, columns=["month", "product_id", "forecast_units"])
fc.to_csv(os.path.join(HERE, "forecast_2026.csv"), index=False)
print("\n2026 forecast total units:", int(fc.forecast_units.sum()))
