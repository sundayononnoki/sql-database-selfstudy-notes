-- 01_seed_data.sql
PRAGMA foreign_keys = ON;

INSERT INTO products (id, name, category, price_cents) VALUES
  (1, 'Apple',  'Food', 120),
  (2, 'Banana', 'Food', 80),
  (3, 'Notebook', 'Stationery', 350),
  (4, 'Pen', 'Stationery', 150),
  (5, 'Coffee', 'Drink', 450);

INSERT INTO orders (id, customer_name, created_at) VALUES
  (1, 'Mika', '2026-02-03T10:00:00Z'),
  (2, 'Ryou', '2026-02-03T11:00:00Z');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
  (1, 1, 2),
  (1, 5, 1),
  (2, 3, 1),
  (2, 4, 3);
