-- ============================================================
-- 7 analysis queries (SQLite). Run in DB Browser for SQLite,
-- or with run_queries.py. Each query answers one business question.
-- ============================================================

-- Q1. Yearly demand and revenue by product family  (JOIN + GROUP BY)
SELECT strftime('%Y', d.month)                     AS year,
       p.family,
       SUM(d.units_sold)                           AS units,
       ROUND(SUM(d.units_sold * p.unit_price)/1e7, 2) AS revenue_rs_crore
FROM demand_history d
JOIN products p ON p.product_id = d.product_id
GROUP BY year, p.family
ORDER BY year, revenue_rs_crore DESC;

-- Q2. Which calendar months are busiest?  (seasonality)
SELECT strftime('%m', month)        AS month_no,
       ROUND(AVG(total_units), 0)   AS avg_total_units
FROM (SELECT month, SUM(units_sold) AS total_units
      FROM demand_history GROUP BY month)
GROUP BY month_no
ORDER BY month_no;

-- Q3. Stock coverage and status per product  (CTE + JOIN)
WITH avg_demand AS (
    SELECT product_id, AVG(units_sold) AS avg_monthly
    FROM demand_history
    WHERE month >= '2025-01-01'
    GROUP BY product_id
)
SELECT p.product_name,
       f.on_hand_units,
       ROUND(a.avg_monthly, 0)                         AS avg_monthly_demand,
       ROUND(f.on_hand_units * 1.0 / a.avg_monthly, 2) AS coverage_months,
       CASE WHEN f.on_hand_units * 1.0 / a.avg_monthly < 0.6 THEN 'Low stock'
            WHEN f.on_hand_units * 1.0 / a.avg_monthly > 2   THEN 'Excess'
            ELSE 'OK' END                              AS status,
       ROUND(f.on_hand_units * p.unit_cost / 1e5, 1)   AS stock_value_rs_lakh
FROM finished_inventory f
JOIN products p     ON p.product_id = f.product_id
JOIN avg_demand a   ON a.product_id = f.product_id
ORDER BY coverage_months;

-- Q4. Supplier scorecard: on-time %, avg delay, rejection %  (JOIN + aggregation)
SELECT s.supplier_name,
       COUNT(*)                                                         AS po_count,
       ROUND(100.0 * SUM(CASE WHEN po.received_date <= po.promised_date THEN 1 ELSE 0 END) / COUNT(*), 1) AS on_time_pct,
       ROUND(AVG(julianday(po.received_date) - julianday(po.order_date)), 1)  AS avg_lead_days,
       ROUND(100.0 * SUM(po.qty_rejected) / SUM(po.qty_received), 2)    AS rejection_pct
FROM purchase_orders po
JOIN suppliers s ON s.supplier_id = po.supplier_id
GROUP BY s.supplier_name
ORDER BY on_time_pct;

-- Q5. Component cover at current stock  (two CTEs + JOINs; uses the BOM)
WITH avg_demand AS (
    SELECT product_id, AVG(units_sold) AS avg_monthly
    FROM demand_history WHERE month >= '2025-01-01' GROUP BY product_id
),
component_need AS (
    SELECT b.component_id, SUM(b.qty_per_unit * a.avg_monthly) AS monthly_need
    FROM bom b JOIN avg_demand a ON a.product_id = b.product_id
    GROUP BY b.component_id
)
SELECT c.component_name,
       s.supplier_name,
       ROUND(n.monthly_need, 0)                                              AS monthly_need,
       i.on_hand_units + i.on_order_units                                    AS on_hand_plus_on_order,
       ROUND((i.on_hand_units + i.on_order_units) / n.monthly_need, 2)       AS months_of_cover,
       c.planned_lead_time_days
FROM components c
JOIN suppliers s            ON s.supplier_id  = c.supplier_id
JOIN component_inventory i  ON i.component_id = c.component_id
JOIN component_need n       ON n.component_id = c.component_id
ORDER BY months_of_cover;

-- Q6. Capacity utilization in 2025 (hours used by actual demand vs available)  (CTE + JOIN)
WITH hours_used AS (
    SELECT d.month, SUM(d.units_sold * p.hours_per_unit) AS required_hours
    FROM demand_history d JOIN products p ON p.product_id = d.product_id
    WHERE d.month >= '2025-01-01'
    GROUP BY d.month
)
SELECT h.month,
       ROUND(h.required_hours, 0)                                   AS required_hours,
       c.working_days * c.line_hours_per_day - c.maintenance_hours  AS available_hours,
       ROUND(100.0 * h.required_hours /
             (c.working_days * c.line_hours_per_day - c.maintenance_hours), 1) AS utilization_pct
FROM hours_used h
JOIN capacity_plan c ON c.month = h.month
ORDER BY h.month;

-- Q7. Which products are exposed to the weakest suppliers?  (multi-table JOIN)
WITH supplier_perf AS (
    SELECT supplier_id,
           100.0 * SUM(CASE WHEN received_date <= promised_date THEN 1 ELSE 0 END) / COUNT(*) AS on_time_pct
    FROM purchase_orders GROUP BY supplier_id
)
SELECT p.product_name,
       COUNT(DISTINCT c.component_id)       AS components_from_weak_suppliers,
       GROUP_CONCAT(DISTINCT s.supplier_name) AS weak_suppliers,
       ROUND(AVG(sp.on_time_pct), 1)    AS avg_on_time_pct_of_those_lines
FROM bom b
JOIN products p        ON p.product_id   = b.product_id
JOIN components c      ON c.component_id = b.component_id
JOIN suppliers s       ON s.supplier_id  = c.supplier_id
JOIN supplier_perf sp  ON sp.supplier_id = s.supplier_id
WHERE sp.on_time_pct < 85
GROUP BY p.product_name
ORDER BY components_from_weak_suppliers DESC, p.product_name;
