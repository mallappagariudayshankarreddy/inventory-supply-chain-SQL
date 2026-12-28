CREATE TABLE suppliers (
  supplier_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  supplier_id INT NOT NULL REFERENCES suppliers,
  stock_qty INT NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
  reorder_level INT NOT NULL
);

CREATE TABLE purchase_orders (
  po_id SERIAL PRIMARY KEY,
  product_id INT NOT NULL REFERENCES products,
  quantity INT NOT NULL CHECK (quantity > 0),
  order_date DATE NOT NULL DEFAULT CURRENT_DATE,
  expected_date DATE NOT NULL,
  received_date DATE
);

CREATE TABLE stock_movements (
  movement_id SERIAL PRIMARY KEY,
  product_id INT NOT NULL REFERENCES products,
  change_qty INT NOT NULL CHECK (change_qty <> 0),  -- positive = in, negative = out
  moved_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE reorder_alerts (
  alert_id SERIAL PRIMARY KEY,
  product_id INT NOT NULL REFERENCES products,
  created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE INDEX idx_movements_product_date ON stock_movements (product_id, moved_at);
