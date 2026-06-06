CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    registration_date DATE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(100),
    price NUMERIC(10,2)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    status VARCHAR(20),
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT
);

INSERT INTO categories(category_name) VALUES
('Смартфоны'),
('Ноутбуки'),
('Наушники'),
('Телевизоры'),
('Игровые консоли');

INSERT INTO products(category_id,product_name,price) VALUES
(1,'iPhone 15',450000),
(1,'Samsung Galaxy S24',390000),
(1,'Xiaomi 14',270000),
(2,'MacBook Air M3',720000),
(2,'Lenovo ThinkPad',560000),
(3,'AirPods Pro',140000),
(3,'Sony WH1000XM5',180000),
(4,'LG OLED C4',950000),
(5,'PlayStation 5',350000),
(5,'Xbox Series X',330000);

INSERT INTO customers
(first_name,last_name,registration_date)
VALUES
('Айбек','Нурланов','2024-01-15'),
('Алина','Серикова','2024-02-10'),
('Данияр','Омаров','2024-03-05'),
('Айжан','Бекова','2024-04-12'),
('Ерасыл','Тлеубаев','2024-05-20');

DO $$
DECLARE
    i INT;
BEGIN
    FOR i IN 1..20 LOOP
        INSERT INTO order_items(order_id, product_id, quantity)
        VALUES (
            floor(random()*5 + 1)::int,
            floor(random()*10 + 1)::int,
            floor(random()*3 + 1)::int
        );
    END LOOP;
END $$;
