# Assumptions

| # | Assumption | Value | Where changed |
|---|---|---|---|
| 1 | All data is synthetic, generated with seed 42 | - | `python/01_generate_data.py` |
| 2 | Service level target | 95% (Z = 1.645) | Assumptions!B4 |
| 3 | Days per month | 30 | Assumptions!B6 |
| 4 | Safety stock formula | Z x std dev of monthly demand x SQRT(lead time days / 30) | Inventory_Plan |
| 5 | Reorder point | avg daily demand x lead time + safety stock | Inventory_Plan |
| 6 | Excess threshold | more than 2 months of stock | Assumptions!B7 |
| 7 | Component safety stock | 20% of monthly requirement | Assumptions!B8 |
| 8 | Capacity | 168 line-hours per working day (7 lines x 3 shifts x 8 h) minus planned maintenance | Data_Capacity |
| 9 | Overload / slack thresholds | above 100% / below 85% | Assumptions!B9-B10 |
| 10 | Supplier score weights | 60% on-time, 40% quality; rejection of 5% = quality score 0 | Assumptions!B12, B11 |
| 11 | Grade cut-offs | A >= 85%, B >= 70%, else C | Assumptions!B14-B15 |
| 12 | Overtime extra cost | Rs 1,500 per line-hour (**assumed**) | Assumptions!B16 |
| 13 | Inventory carrying cost | 20% per year (**assumed**) | Assumptions!B17 |
| 14 | Average time pre-built stock is held | 2 months (**assumed**) | Assumptions!B18 |
| 15 | Forecast method | same month 2025 x (1 + product growth 2025 vs 2024) | Forecast_2026 |
| 16 | Production = demand (no separate sales vs production data) | - | - |
| 17 | Finished-goods "lead time" = production lead time | days in Data_Products | - |
| 18 | MRP uses one planning month (Jan-2026) and ignores supplier lead-time offsets | - | Assumptions!B19 |
