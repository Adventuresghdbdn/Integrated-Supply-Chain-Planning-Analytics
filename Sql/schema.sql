-- Database schema for the Supply Chain Planning case study (SQLite)
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS components;
DROP TABLE IF EXISTS bom;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS demand_history;
DROP TABLE IF EXISTS finished_inventory;
DROP TABLE IF EXISTS component_inventory;
DROP TABLE IF EXISTS purchase_orders;
DROP TABLE IF EXISTS capacity_plan;

CREATE TABLE products (
    product_id TEXT PRIMARY KEY, product_name TEXT, family TEXT,
    unit_cost REAL, unit_price REAL, hours_per_unit REAL, prod_lead_time_days INTEGER);
CREATE TABLE suppliers (
    supplier_id TEXT PRIMARY KEY, supplier_name TEXT, category TEXT, city TEXT);
CREATE TABLE components (
    component_id TEXT PRIMARY KEY, component_name TEXT, supplier_id TEXT REFERENCES suppliers(supplier_id),
    unit_cost REAL, planned_lead_time_days INTEGER);
CREATE TABLE bom (
    product_id TEXT REFERENCES products(product_id), component_id TEXT REFERENCES components(component_id),
    qty_per_unit INTEGER);
CREATE TABLE demand_history (
    month TEXT, product_id TEXT REFERENCES products(product_id), units_sold INTEGER);
CREATE TABLE finished_inventory (
    product_id TEXT REFERENCES products(product_id), on_hand_units INTEGER, on_order_units INTEGER);
CREATE TABLE component_inventory (
    component_id TEXT REFERENCES components(component_id), on_hand_units INTEGER, on_order_units INTEGER);
CREATE TABLE purchase_orders (
    po_id TEXT PRIMARY KEY, supplier_id TEXT REFERENCES suppliers(supplier_id),
    component_id TEXT REFERENCES components(component_id),
    order_date TEXT, promised_date TEXT, received_date TEXT,
    qty_ordered INTEGER, qty_received INTEGER, qty_rejected INTEGER);
CREATE TABLE capacity_plan (
    month TEXT, working_days INTEGER, line_hours_per_day INTEGER, maintenance_hours INTEGER);
