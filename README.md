# Inventory and Supply Chain Management (PostgreSQL)

A database that tracks products, suppliers, purchase orders and stock movements.

## Features
- Stock updates automatically through a trigger
- Low-stock reorder alerts
- Stored procedure to receive purchase orders
- Constraint that blocks selling more than is in stock
- Reports: reorder list, supplier on-time rate, top sellers, slow stock, monthly trend

## Tables
`suppliers` → `products` → `purchase_orders`, `stock_movements`, `reorder_alerts`

## How to run (PostgreSQL 11 or later)
```bash
createdb inventory
psql -d inventory -f 01_schema.sql
psql -d inventory -f 02_logic.sql
psql -d inventory -f 03_sample_data.sql
psql -d inventory -f 04_queries.sql
```

## Try it
```sql
CALL receive_order(6);                     -- adds 25 monitors
INSERT INTO stock_movements (product_id, change_qty) VALUES (4, -999);  -- rejected
```
The sample data is made up for practice.
