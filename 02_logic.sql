-- Keeps stock up to date and raises an alert when it runs low
CREATE FUNCTION apply_movement() RETURNS trigger AS $$
BEGIN
  UPDATE products SET stock_qty = stock_qty + NEW.change_qty
  WHERE product_id = NEW.product_id;

  INSERT INTO reorder_alerts (product_id)
  SELECT product_id FROM products
  WHERE product_id = NEW.product_id
    AND stock_qty <= reorder_level
    AND NEW.change_qty < 0;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_movement
AFTER INSERT ON stock_movements
FOR EACH ROW EXECUTE FUNCTION apply_movement();

-- Marks a purchase order as received and adds its stock
CREATE PROCEDURE receive_order(p_po INT)
LANGUAGE plpgsql AS $$
DECLARE
  v_product INT;
  v_qty INT;
BEGIN
  UPDATE purchase_orders SET received_date = CURRENT_DATE
  WHERE po_id = p_po AND received_date IS NULL
  RETURNING product_id, quantity INTO v_product, v_qty;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Order not found or already received';
  END IF;

  INSERT INTO stock_movements (product_id, change_qty)
  VALUES (v_product, v_qty);
END;
$$;
