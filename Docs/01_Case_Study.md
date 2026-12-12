# Integrated Supply Chain Planning & Analytics
### A student case study for a fictional electrical-equipment plant (Vadodara)

> **Disclaimer.** This is a fictional training case. The plant, data, costs and suppliers are invented (synthetic data, fixed random seed). It is not Schneider Electric's data or an actual company project, and it is not work experience.

## 1. Business scenario
A plant in Vadodara makes circuit-protection and distribution products (MCB, RCCB, MCCB, contactors, distribution boards, isolators). Management sees:
- demand that moves with the season,
- too much stock on some products and too little on others,
- late and rejected supplier deliveries,
- limited production hours, and
- difficulty balancing customer service against inventory cost.

**My task:** analyse the situation and recommend a practical 2026 supply plan.

## 2. Data used (synthetic)
8 products, 10 components, 5 suppliers, 24 months of demand (2024-25), stock at 31-Dec-2025, 240 purchase orders (2025), monthly capacity. See `03_Data_Dictionary.md`.

## 3. Method (all steps are elementary and reproducible)
| Step | Tool | What I did |
|---|---|---|
| 1. Demand analysis | Excel (SUMIFS), SQL, Python | Yearly growth, seasonal index, variability |
| 2. Forecast | Excel, Python | 2026 forecast = same month 2025 x (1 + product growth). Tested against moving average and linear regression |
| 3. Inventory planning | Excel | Safety stock, reorder point, coverage, net requirement, status |
| 4. Component planning | Excel | BOM explosion of the Jan-2026 forecast -> component net requirements |
| 5. S&OP | Excel | Forecast hours vs available hours by month; decide what to shift; compare cost of overtime vs building ahead |
| 6. Suppliers | Excel, SQL | On-time %, lead time, rejection %, weighted score and grade |
| 7. Dashboard | Excel, Power BI | KPIs and charts |

## 4. Findings
**Demand.** 2026 forecast is about **413,000 units (+5.4% vs 2025)**, roughly Rs 33 crore revenue. Demand peaks in March, Sep-Nov, and dips in Jul-Aug. A flat moving average misses this pattern (12% error vs about 8% for the seasonal methods).

**Forecast accuracy.** On a Jul-Dec 2025 hold-out: linear regression 8.2% MAPE, seasonal naive + growth 8.3%, 3-month moving average 12.0%. The two best are nearly tied; I used seasonal naive in Excel because it is easy to explain and audit.

**Capacity.** Required line-hours exceed available hours in **4 months**: March (104%), September (101%), **October (121%)** and November (112%). About 1,450 hours are short, while July and August run at only 82-84%.

**Inventory.** Contactor 25A (0.35 months of stock) and RCCB 2P 40A (0.5 months) are at shortage risk; MCCB 250A (3.4 months) and Distribution Board 8W (3.0 months) are in excess, with roughly **Rs 64 lakh** of stock above the max level.

**Components.** 5 of 10 components need an order for the January plan; the largest value is copper contact sets (about Rs 6.8 lakh) and 4 of the 5 are sourced from the two weakest suppliers.

**Suppliers.** Overall on-time delivery is 87.5%. CopperTech (75% on time) and ElectroParts (82% on time, 4.5% rejection, 19-day average lead time) are Grade C. They supply parts used in every product.

## 5. Recommendation (the S&OP decision)
1. **Build ahead:** move about 1,500 line-hours of production earlier - roughly 170 h from Mar to Jan and 1,330 h from Sep-Nov into Jul-Aug. This brings every month to about 100% or below without overtime.
2. **Cost check:** with the assumed overtime premium (Rs 1,500/h) the overtime avoided is about Rs 21.7 lakh versus about Rs 2.4 lakh carrying cost of building ahead, so shifting is cheaper by about **Rs 19 lakh**. *These two rates are my assumptions; the decision flips only if carrying cost is far higher than assumed.*
3. **Inventory:** release production for Contactor 25A and RCCB; pause production on MCCB 250A and Distribution Board 8W.
4. **Suppliers:** place the component orders now, place the copper/electro-mechanical orders first, and agree an on-time and quality improvement plan with the two Grade C suppliers; consider a second source for contact sets.
5. **Process:** repeat this review every month (update demand, re-run forecast, review overload months).

## 6. Limitations (be upfront about these)
- Data is synthetic, so the numbers show the method, not real plant performance.
- Safety stock uses the std deviation of 2025 monthly demand, which includes seasonality; this is conservative.
- No machine-level scheduling; shifts assume the same product mix.
- Overtime premium and carrying-cost rate are assumed.
- Only 24 months of history, so no real validation of the forecast beyond one 6-month hold-out.
