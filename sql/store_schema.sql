-- Schema and seed data for a small bookstore ordering system

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    category VARCHAR(60) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL,
    stock_qty INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE customer_orders (
    order_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(120) NOT NULL,
    order_date DATE NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,
    notes TEXT
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL REFERENCES customer_orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO products (title, category, unit_price, stock_qty) VALUES
    ('Café torrado em grãos 250g', 'Cafés', 29.90, 40),
    ('Blend especial de chás 100g', 'Chás', 22.50, 30),
    ('Biscoitos amanteigados 200g', 'Snacks', 18.00, 25);

INSERT INTO customer_orders (customer_name, order_date, total_amount, notes) VALUES
    ('Marina Souza', '2024-05-03', 64.40, 'Pedido para presente'),
    ('Carlos Lima', '2024-05-05', 22.50, NULL),
    ('Rafael Torres', '2024-05-06', 47.90, 'Retirar no balcão');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 2, 29.90),
    (1, 3, 1, 18.00),
    (2, 2, 1, 22.50),
    (3, 1, 1, 29.90),
    (3, 3, 1, 18.00);
