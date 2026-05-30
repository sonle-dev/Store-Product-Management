CREATE DATABASE StoreProductDB;
CREATE SCHEMA store;

CREATE TABLE store.products
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock INT NOT NULL
);

INSERT INTO store.products
(
    name,
    category,
    price,
    stock
)
VALUES
    ('Laptop Dell', 'Điện tử', 18000000, 10),

    ('IPhone 15', 'Điện tử', 22000000, 8),

    ('Tai nghe Bluetooth', 'Điện tử', 1500000, 30),

    ('Bàn học gỗ', 'Nội thất', 2500000, 15),

    ('Ghế xoay văn phòng', 'Nội thất', 3200000, 12);

SELECT
    id,
    name,
    category,
    price,
    stock
FROM store.products;

SELECT
    id,
    name,
    category,
    price,
    stock
FROM store.products;

SELECT
    id,
    name,
    category,
    price,
    stock
FROM store.products
ORDER BY
    price DESC
    LIMIT 3;

SELECT
    id,
    name,
    category,
    price,
    stock
FROM store.products
WHERE
    category = 'Điện tử'
  AND price < 10000000;

SELECT
    id,
    name,
    category,
    price,
    stock
FROM store.products
ORDER BY
    stock ASC;