CREATE DATABASE IF NOT EXISTS BTTH02;
USE BTTH02;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(70) NOT NULL,
    phone VARCHAR(12) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL,
    customer_type ENUM('Normal','VIP') NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price INT NOT NULL,
    stock INT DEFAULT 0
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    status ENUM('completed','cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    total_price INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Nguyễn Văn A','111','Hà Nội','VIP'),
(2,'Trần Thị B','222','Hồ Chí Minh','Normal'),
(3,'Lê Văn C','333','Hà Nội','Normal'),
(4,'Nguyễn Thị D','444','Đà Nẵng','VIP'),
(5,'Phạm Văn E','555','Hải Phòng','Normal'),
(6,'Hoàng Văn F','666','Hà Nội','Normal'),
(7,'Vũ Thị G','777','Nam Định','Normal');

INSERT INTO products VALUES
(1,'Coca Cola','Nước giải khát',10000,10),
(2,'Pepsi','Nước giải khát',12000,5),
(3,'Trà sữa','Nước giải khát',50000,0), 
(4,'Bánh mì','Đồ ăn',15000,20),
(5,'Cà phê','Nước giải khát',30000,8),
(6,'Trà đá','Nước giải khát',5000,15),
(7,'Nước cam','Nước giải khát',20000,10),
(8,'Phở bò','Đồ ăn',40000,6),
(9,'Sinh tố','Nước giải khát',45000,3),
(10,'Bún chả','Đồ ăn',35000,7);

INSERT INTO orders VALUES
(1,1,'2024-01-01','completed'),
(2,2,'2024-01-02','completed'),
(3,3,'2024-01-03','cancelled'),
(4,4,'2024-01-04','completed'),
(5,1,'2024-01-05','completed');

INSERT INTO order_details VALUES
(1,1,1,2,20000),
(2,1,2,1,12000),
(3,2,4,2,30000),
(4,2,5,1,30000),
(5,3,6,3,15000),
(6,3,7,1,20000),
(7,4,8,1,40000),
(8,4,9,2,90000),
(9,5,1,1,10000),
(10,5,5,2,60000),
(11,5,7,1,20000),
(12,1,9,1,45000);


-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.
SELECT * FROM products
WHERE category = "Nước giải khát" AND (price BETWEEN 10000 AND 50000) AND stock > 0;

-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
SELECT * FROM customers
WHERE full_name LIKE "Nguyễn%" OR address = "Hà Nội";

-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
SELECT order_id,full_name ,order_date, status FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
ORDER BY order_date DESC;

-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
SELECT c.full_name, o.order_date, p.product_name, od.quantity, p.price
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id

INNER JOIN order_details od
ON o.order_id = od.order_id

INNER JOIN products p
ON p.product_id = od.product_id;

-- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ. 
SELECT *
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;
