INSERT INTO suppliers (name) VALUES
  ('Sri Venkateswara Traders'), ('Deccan Electronics'), ('Coastal Distributors');

INSERT INTO products (name, supplier_id, reorder_level) VALUES
  ('Keyboard', 1, 20), ('Mouse', 1, 30), ('Monitor', 2, 10),
  ('Printer', 2, 5), ('USB Cable', 3, 50), ('Webcam', 3, 10);

-- Opening stock
INSERT INTO stock_movements (product_id, change_qty, moved_at) VALUES
  (1,100,now() - interval '150 days'), (2,150,now() - interval '150 days'),
  (3,40,now() - interval '150 days'),  (4,15,now() - interval '150 days'),
  (5,300,now() - interval '150 days'), (6,25,now() - interval '150 days');

-- Sales
INSERT INTO stock_movements (product_id, change_qty, moved_at) VALUES
  (1,-30,now() - interval '60 days'),  (2,-60,now() - interval '55 days'),
  (3,-18,now() - interval '45 days'),  (5,-120,now() - interval '40 days'),
  (1,-55,now() - interval '20 days'),  (2,-70,now() - interval '15 days'),
  (3,-15,now() - interval '10 days'),  (5,-90,now() - interval '5 days');

INSERT INTO purchase_orders (product_id, quantity, order_date, expected_date, received_date) VALUES
  (1,100,CURRENT_DATE-90,CURRENT_DATE-80,CURRENT_DATE-82),
  (2,150,CURRENT_DATE-70,CURRENT_DATE-60,CURRENT_DATE-55),
  (3,30,CURRENT_DATE-50,CURRENT_DATE-40,CURRENT_DATE-40),
  (4,10,CURRENT_DATE-40,CURRENT_DATE-30,CURRENT_DATE-25),
  (5,200,CURRENT_DATE-30,CURRENT_DATE-20,CURRENT_DATE-22),
  (3,25,CURRENT_DATE-5,CURRENT_DATE+5,NULL);
-- Note: past orders are history only and are not added to stock again.
