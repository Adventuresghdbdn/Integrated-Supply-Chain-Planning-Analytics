# 📦 Integrated Supply Chain Planning & Analytics

\<p align="center">   \<img src="[https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white](https://img.shields.io/badge/Python-3776AB?style=for-the-badge\&logo=python\&logoColor=white)" alt="Python"/>   \<img src="[https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge\&logo=microsoftsqlserver\&logoColor=white)" alt="SQL Server"/>   \<img src="[https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white](https://img.shields.io/badge/Excel-217346?style=for-the-badge\&logo=microsoftexcel\&logoColor=white)" alt="Excel"/>   \<img src="[https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge\&logo=powerbi\&logoColor=black)" alt="Power BI"/> \</p>

\<p align="center">   \<img src="[https://img.shields.io/badge/Supply_Chain-Demand_Planning-2563EB?style=flat-square](https://img.shields.io/badge/Supply_Chain-Demand_Planning-2563EB?style=flat-square)" alt="Demand planning"/>   \<img src="[https://img.shields.io/badge/Inventory-Optimization-059669?style=flat-square](https://img.shields.io/badge/Inventory-Optimization-059669?style=flat-square)" alt="Inventory optimization"/>   \<img src="[https://img.shields.io/badge/S%26OP-Production_Planning-7C3AED?style=flat-square](https://img.shields.io/badge/S%26OP-Production_Planning-7C3AED?style=flat-square)" alt="S&OP"/>   \<img src="[https://img.shields.io/badge/Data-Synthetic_Training_Case-blue?style=flat-square](https://img.shields.io/badge/Data-Synthetic_Training_Case-blue?style=flat-square)" alt="Synthetic case"/> \</p>

\<p align="center">   \<strong>From demand forecasting to inventory optimization — building a data-driven supply chain plan.\</strong> \</p>

\<p align="center">   An end-to-end supply chain analytics case study focused on demand planning, inventory management, material requirements, production capacity, and supplier performance for a fictional electrical-equipment manufacturing plant in Vadodara, India. \</p>

---

> **Disclaimer:** This is an independent student training case study using entirely synthetic data. The plant, suppliers, costs, and operational figures are fictional. This project does not use Schneider Electric's internal data and is not an actual company project or work experience.

## 🎯 Project Overview

Managing a manufacturing supply chain requires balancing customer demand, inventory availability, production capacity, and supplier reliability.

In this case study, I analysed a fictional electrical-equipment manufacturing plant experiencing:

- Seasonal fluctuations in customer demand.
- Excess inventory in some products and shortage risks in others.
- Production capacity constraints during peak-demand months.
- Delayed and rejected supplier deliveries.
- Challenges in balancing customer service with inventory and production costs.

**Objective:** Develop a practical 2026 supply chain plan using elementary forecasting, inventory planning, material requirements planning, supplier evaluation, and Sales & Operations Planning (S&OP).

### ✨ Key Areas Covered

- 📈 **Demand Planning:** Analyse historical demand, growth, seasonality, and forecast requirements.
- 📦 **Inventory Optimization:** Calculate safety stock, reorder points, stock coverage, and net requirements.
- 🏭 **Production Planning:** Compare required production hours with available capacity.
- 🔩 **Material Requirements Planning:** Explode the Bill of Materials (BOM) to identify component requirements.
- 🤝 **Supplier Performance:** Evaluate on-time delivery, lead time, rejection rate, and supplier grades.
- 📊 **S&OP Analysis:** Balance demand and supply through production shifting and cost comparison.
- 📉 **Dashboarding:** Present operational KPIs and planning insights through Excel and Power BI.

---

## 🏗️ Supply Chain Planning Framework

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/Stage_1-Demand_Analysis-2563EB?style=for-the-badge](https://img.shields.io/badge/Stage_1-Demand_Analysis-2563EB?style=for-the-badge)" alt="Demand analysis"/>
&#x20; \<img src="[https://img.shields.io/badge/Stage_2-Forecasting-7C3AED?style=for-the-badge](https://img.shields.io/badge/Stage_2-Forecasting-7C3AED?style=for-the-badge)" alt="Forecasting"/>
&#x20; \<img src="[https://img.shields.io/badge/Stage_3-Inventory_Planning-0891B2?style=for-the-badge](https://img.shields.io/badge/Stage_3-Inventory_Planning-0891B2?style=for-the-badge)" alt="Inventory planning"/>
&#x20; \<img src="[https://img.shields.io/badge/Stage_4-MRP-059669?style=for-the-badge](https://img.shields.io/badge/Stage_4-MRP-059669?style=for-the-badge)" alt="MRP"/>
\</p>

```mermaid
flowchart TD
    A[Historical Demand Data] --> B[Demand Analysis]
    B --> C[Growth and Seasonal Analysis]
    C --> D[2026 Demand Forecast]

    D --> E[Inventory Planning]
    E --> F[Safety Stock and Reorder Point]
    E --> G[Stock Coverage and Net Requirements]

    D --> H[Production Capacity Planning]
    H --> I[Required Hours vs Available Hours]
    I --> J[S&OP Decisions]

    D --> K[BOM Explosion]
    K --> L[Component Requirements]
    L --> M[Procurement Planning]

    N[Purchase Order History] --> O[Supplier Performance Analysis]
    O --> P[Supplier Scorecard]

    J --> Q[Integrated Supply Chain Plan]
    M --> Q
    P --> Q
    Q --> R[Excel and Power BI Reporting]
```

### 🔄 Analytical Workflow

1. **Data preparation:** Organise historical demand, product, component, supplier, inventory, and purchase-order data.
2. **Demand analysis:** Calculate annual demand growth, seasonal patterns, and demand variability.
3. **Demand forecasting:** Estimate monthly 2026 demand and compare forecasting methods.
4. **Inventory planning:** Calculate safety stock, reorder points, stock coverage, and replenishment requirements.
5. **Material planning:** Use BOM relationships to calculate component requirements for the production plan.
6. **Capacity planning:** Identify months where required production hours exceed available capacity.
7. **Supplier evaluation:** Measure delivery reliability, lead time, rejection rate, and supplier performance.
8. **S&OP:** Recommend production shifting, procurement priorities, and inventory adjustments.

---

## 🛠️ Technology Stack

\<p align="center">
&#x20; \<img src="[https://skillicons.dev/icons?i=python,mysql,git,github&theme=light](https://skillicons.dev/icons?i=python,mysql,git,github\&theme=light)" alt="Development technologies"/>
\</p>

| Technology       | Purpose                                                                     |
| ---------------- | --------------------------------------------------------------------------- |
| Microsoft Excel  | Demand forecasting, inventory calculations, capacity planning, and analysis |
| SQL / SQL Server | Data querying, aggregation, and supplier analysis                           |
| Python           | Data analysis and forecasting method comparison                             |
| Pandas & NumPy   | Data manipulation and numerical analysis                                    |
| Scikit-learn     | Linear Regression forecasting                                               |
| Power BI         | KPI visualisation and supply chain reporting                                |
| Git & GitHub     | Version control and project documentation                                   |

---

## 📂 Dataset Overview

The project uses a synthetic dataset representing a fictional electrical-equipment manufacturing plant in Vadodara, India.

| Dataset             | Description                                |
| ------------------- | ------------------------------------------ |
| Product Master      | 8 finished electrical products             |
| Component Master    | 10 raw materials and components            |
| Supplier Master     | 5 suppliers                                |
| Demand History      | 24 months of historical demand (2024–2025) |
| Inventory Snapshot  | Inventory position as of 31 December 2025  |
| Purchase Orders     | 240 purchase-order records from 2025       |
| Production Capacity | Monthly production capacity data           |

**Planning horizon:** January–December 2026.

The dataset is designed to demonstrate practical supply chain planning concepts using a small, understandable manufacturing scenario.

---

## 📈 Demand Forecasting

The first step was to understand historical demand patterns and estimate future requirements.

### Forecasting Methods Compared

| Method                  | Description                                                 |
| ----------------------- | ----------------------------------------------------------- |
| Seasonal Naive + Growth | Same-month previous-year demand adjusted for product growth |
| Moving Average          | Three-month moving average                                  |
| Linear Regression       | Regression-based demand estimation                          |

### Forecast Accuracy

\<badge color="success">Best accuracy on the hold-out period\</badge>

| Forecasting Method      |     MAPE |
| ----------------------- | -------: |
| Linear Regression       | **8.2%** |
| Seasonal Naive + Growth |     8.3% |
| 3-Month Moving Average  |    12.0% |

*Evaluation period: July–December 2025.*

The seasonal method and linear regression performed almost equally well. I selected the seasonal naive method for the Excel planning model because it is easier to explain, reproduce, and audit.

### Key Demand Insights

- Forecasted 2026 demand: approximately **413,000 units**.
- Expected demand growth: **5.4%** compared with 2025.
- Estimated revenue: approximately **₹33 crore**.
- Demand peaks during March and September–November.
- Demand is relatively lower during July and August.

---

## 📦 Inventory Optimization

The objective was to identify products with shortage risks and products carrying excess stock.

### Inventory Planning Metrics

| Metric              | Purpose                                                  |
| ------------------- | -------------------------------------------------------- |
| Safety Stock        | Maintain a buffer against demand variability             |
| Reorder Point (ROP) | Identify when replenishment should be triggered          |
| Stock Coverage      | Estimate how long available inventory can support demand |
| Net Requirement     | Calculate additional quantity required                   |
| Maximum Stock Level | Identify potential excess inventory                      |

### Key Findings

\<badge color="danger">Shortage Risk\</badge>

- Contactor 25A: approximately **0.35 months** of stock.
- RCCB 2P 40A: approximately **0.5 months** of stock.

\<badge color="warning">Excess Inventory\</badge>

- MCCB 250A: approximately **3.4 months** of stock.
- Distribution Board 8W: approximately **3.0 months** of stock.
- Approximately **₹64 lakh** of inventory is above the defined maximum stock levels.

**Planning implication:** Prioritise replenishment of shortage-risk products while reviewing or pausing production of products with excess inventory.

---

## 🏭 Production Planning & S&OP

Production capacity was evaluated by comparing forecast-driven production hours with available monthly capacity.

### Capacity Utilisation

| Month     | Capacity Utilisation |
| --------- | -------------------: |
| March     |                 104% |
| September |                 101% |
| October   |             **121%** |
| November  |                 112% |

Four months exceed available production capacity.

Approximately **1,450 production hours** need to be shifted or otherwise accommodated. In comparison, July and August operate at approximately 82–84% capacity utilisation.

### Proposed S&OP Action

- Shift approximately 170 production hours from March to January.
- Move approximately 1,330 production hours from September–November into July–August.
- Prioritise products facing shortage risks.
- Use available capacity during lower-demand months to build inventory ahead of peak demand.

### Cost Comparison

| Cost Component                     | Estimated Cost |
| ---------------------------------- | -------------: |
| Overtime cost avoided              |     ₹21.7 lakh |
| Additional inventory carrying cost |      ₹2.4 lakh |
| Estimated net saving               |   **₹19 lakh** |

The comparison suggests that building inventory ahead of peak demand is more economical than relying on overtime, under the assumed cost rates.

*Note: Overtime and carrying-cost rates are assumptions used for this training case.*

---

## 🔩 Material Requirements Planning (MRP)

The Bill of Materials (BOM) was used to translate finished-product demand into component requirements.

### Planning Process

1. Start with the January 2026 finished-product forecast.
2. Identify the components required for each product.
3. Calculate gross component requirements using BOM quantities.
4. Compare requirements with available inventory.
5. Calculate net procurement requirements.

### Key Findings

- **5 out of 10 components** require procurement for the January 2026 plan.
- Copper contact sets represent the largest procurement value at approximately **₹6.8 lakh**.
- Four of the five components requiring procurement are sourced from the two weakest-performing suppliers.

**Planning implication:** Prioritise procurement of critical components and address supplier reliability before production is affected.

---

## 🤝 Supplier Performance Analysis

Supplier performance was evaluated using historical purchase-order data.

### Evaluation Metrics

- On-Time Delivery (OTD)
- Average Lead Time
- Rejection Rate
- Weighted Supplier Score
- Supplier Performance Grade

### Key Findings

| Supplier     | On-Time Delivery | Rejection Rate | Avg. Lead Time | Grade |
| ------------ | ---------------: | -------------: | -------------: | ----- |
| CopperTech   |              75% |              — |              — | C     |
| ElectroParts |              82% |           4.5% |        19 days | C     |

Overall supplier on-time delivery is **87.5%**.

CopperTech and ElectroParts are the two weakest-performing suppliers in this case. Their components are used across the product range, making supplier reliability an important planning risk.

**Recommended action:** Establish delivery and quality improvement plans and evaluate alternative sourcing for critical components such as copper contact sets.

---

## 💡 Key Business Recommendations

Based on the analysis, the following actions are recommended:

| Area            | Recommended Action                                              |
| --------------- | --------------------------------------------------------------- |
| Demand Planning | Use seasonal demand patterns for monthly forecasting            |
| Inventory       | Replenish shortage-risk products and control excess stock       |
| Production      | Shift production from overloaded months to underutilised months |
| Procurement     | Prioritise the five components requiring January procurement    |
| Suppliers       | Develop improvement plans for Grade C suppliers                 |
| Risk Management | Evaluate alternate sourcing for critical components             |
| S&OP            | Conduct a monthly demand, supply, and capacity review           |

---

## 📊 Overall Project Outcomes

| Business Metric                       |         Finding |
| ------------------------------------- | --------------: |
| 2026 Forecast Demand                  | \~413,000 units |
| Demand Growth                         |           +5.4% |
| Forecast MAPE (Linear Regression)     |            8.2% |
| Capacity Overload                     |        4 months |
| Production Hours to Shift             |   \~1,450 hours |
| Excess Inventory Value                |      \~₹64 lakh |
| Components Requiring Procurement      |     5 out of 10 |
| Overall Supplier OTD                  |           87.5% |
| Estimated Net Saving from Build-Ahead |      \~₹19 lakh |

---

## 📂 Suggested Project Structure

```text
Supply-Chain-Planning-Analytics/
│
├── data/
│   ├── products.csv
│   ├── materials.csv
│   ├── suppliers.csv
│   ├── bom.csv
│   ├── demand_history.csv
│   ├── inventory_snapshot.csv
│   ├── purchase_orders.csv
│   └── production_capacity.csv
│
├── excel/
│   └── Supply_Chain_Planning_Analysis.xlsx
│
├── sql/
│   ├── 01_schema.sql
│   └── 02_analysis_queries.sql
│
├── python/
│   └── demand_forecasting.ipynb
│
├── powerbi/
│   ├── dashboard.pbix
│   └── dashboard_screenshots/
│
├── documentation/
│   ├── 01_Case_Study.md
│   └── 03_Data_Dictionary.md
│
└── README.md
```

*This is the suggested repository structure. Include only files and scripts that are actually present in the GitHub repository.*

---

## ⚠️ Limitations

- All data is synthetic and does not represent actual company performance.
- Safety stock uses the standard deviation of 2025 monthly demand, which includes seasonality and may be conservative.
- Production planning does not include machine-level scheduling or detailed routing.
- Overtime premium and inventory carrying-cost rates are assumed.
- Forecast evaluation uses only a six-month hold-out period from a 24-month history.

These limitations should be considered when interpreting the results.

---

## 🚀 Key Learning Outcomes

Through this project, I explored practical applications of:

- Demand forecasting and seasonal analysis.
- Inventory management and replenishment planning.
- Safety stock and reorder point calculations.
- Bill of Materials (BOM) explosion and MRP.
- Production capacity planning and S&OP.
- Supplier performance measurement.
- Cost-based operational decision-making.
- Data analysis and dashboard-based reporting.

---

## 👨‍💻 Author

**Saurabh Kumar Singh**

B.Tech – Production & Industrial Engineering
National Institute of Technology, Jamshedpur

GitHub: [@Adventuresghdbdn](https://github.com/Adventuresghdbdn)

---

\<p align="center">
&#x20; \<strong>Turning supply chain data into practical planning and operational decisions.\</strong>
\</p>

