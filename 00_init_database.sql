USE sports_shop;
GO

DROP TABLE IF EXISTS sale_items;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS sellers;
DROP TABLE IF EXISTS clients;
GO

CREATE TABLE clients (
    client_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL
);

CREATE TABLE sellers (
    seller_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INT IDENTITY(1,1) PRIMARY KEY,
    product_name NVARCHAR(100) NOT NULL,
    category NVARCHAR(50) NOT NULL,
    manufacturer NVARCHAR(50) NOT NULL,
    stock_quantity INT NOT NULL
);

CREATE TABLE sales (
    sale_id INT IDENTITY(1,1) PRIMARY KEY,
    client_id INT,
    seller_id INT,
    total_amount DECIMAL(10, 2) NOT NULL,
    sale_date DATE NOT NULL,
    FOREIGN KEY (client_id) REFERENCES clients(client_id) ON DELETE CASCADE,
    FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

CREATE TABLE sale_items (
    sale_item_id INT IDENTITY(1,1) PRIMARY KEY,
    sale_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
GO

INSERT INTO clients (first_name, last_name, registration_date) VALUES
(N'Олександр', N'Іванов', '2020-05-10'),
(N'Марія', N'Коваленко', '2019-11-22'),
(N'Петро', N'Сидоренко', '2021-08-15'),
(N'Олена', N'Бойко', '2023-01-10'),
(N'Ігор', N'Ткаченко', '2018-03-05');

INSERT INTO sellers (first_name, last_name) VALUES
(N'Анна', N'Шевченко'),
(N'Дмитро', N'Мельник');

INSERT INTO products (product_name, category, manufacturer, stock_quantity) VALUES
(N'Кросівки бігові', N'взуття', N'Nike', 15),
(N'Кросівки для залу', N'взуття', N'Adidas', 0), 
(N'Футболка спортивна', N'одяг', N'Puma', 30),
(N'М''яч футбольний', N'інвентар', N'Nike', 10),
(N'Гантелі 5кг', N'інвентар', N'FitLife', 25);

INSERT INTO sales (client_id, seller_id, total_amount, sale_date) VALUES
(1, 1, 2500.00, '2023-10-01'),
(2, 2, 1200.00, '2023-10-02'),
(3, 1, 3500.00, '2023-10-05'),
(4, 2, 800.00, '2023-10-10');

INSERT INTO sale_items (sale_id, product_id, quantity, price) VALUES
(1, 1, 1, 2500.00),      
(2, 3, 2, 600.00),       
(3, 1, 1, 2500.00),      
(3, 4, 1, 1000.00),      
(4, 5, 2, 400.00);
GO