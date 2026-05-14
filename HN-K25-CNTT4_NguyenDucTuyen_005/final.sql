CREATE DATABASE product_management;
USE product_management;

-- PHẦN 1: DDL – THIẾT KẾ CSDL
CREATE TABLE products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL, 
    sku_code VARCHAR(10) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    manufacture_date DATE 
);

CREATE TABLE employees (
	employee_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(50) NOT NULL,
    role VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    performance_score FLOAT DEFAULT 5.0 CHECK (performance_score BETWEEN 0.0 AND 5.0) 
);

CREATE TABLE stock_orders (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    employee_id INT,
    order_time DATETIME NOT NULL,
    quantity INT CHECK(quantity > 0),
    status VARCHAR(50) CHECK (status IN ('Pending', 'Completed', 'Cancelled')),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE order_details (
	detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    storage_zone VARCHAR(50) NOT NULL,
    condition_check VARCHAR(50) NOT NULL,
    handling_method VARCHAR(50),
    detail_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES stock_orders(order_id)
);

CREATE TABLE transaction_logs (
	log_id INT PRIMARY KEY AUTO_INCREMENT,
    detail_id INT,
    employee_id INT, 
    log_time DATETIME NOT NULL,
    note VARCHAR(50),
    foreign key (detail_id) references order_details(detail_id),
    foreign key (employee_id) references employees(employee_id)
);

-- PHẦN 2: DML – INSERT, UPDATE, DELETE
-- Câu 1 Viết câu lệnh chèn dữ liệu cho các bảng, sử dụng chính xác dữ liệu mẫu sau
INSERT INTO products (product_id, product_name, sku_code, category, manufacture_date) VALUES
	(1, 'Laptop Dell XPS', 'DELL01', 'Điện tử', '2023-12-03'),
    (2, 'Bàn phím cơ', 'KEY02', 'Phụ kiện', '1996-11-25'),
    (3, 'Chuột Logitech', 'LOG03', 'Phụ kiện', '2001-07-08'),
    (4, 'Màn hình LG 27 inch', 'LG04', 'Điện tử', '1998-01-19'),
    (5, 'Tai nghe Sony', 'SONY05', 'Âm thanh', '2000-09-30');
    
INSERT INTO employees  (employee_id, full_name, role, phone_number, performance_score) VALUES
	(1, 'Nguyễn Văn Hải', 'Chủ kho', '0931112223', 4.8),
    (2, 'Trần Thu Hà', 'Thủ kho', '0932223334', 5.0),
    (3, 'Lê Quốc Tuấn', 'Tài xế', '0933334445', 4.6),
    (4, 'Phạm Minh Châu', 'Kiểm kê', '0934445556', 4.9),
    (5, 'Hoàng Gia Bảo', 'Thủ kho', '0935556667', 4.7);

INSERT INTO stock_orders (order_id, product_id, employee_id, order_time, quantity, status) VALUES
	(7001, 1, 1, '2024-05-20 08:00', 200, 'Pending'),
    (7002, 2, 2, '2024-05-20 09:30', 250, 'Completed'),
    (7003, 3, 3, '2024-05-20 10:15', 300, 'Pending'),
    (7004, 4, 5, '2024-05-21 07:00', 350, 'Completed'),
    (7005, 5, 4, '2024-05-21 08:45', 220, 'Cancelled');
    
INSERT INTO order_details  (detail_id , order_id, storage_zone, condition_check, handling_method, detail_date) VALUES
	(8001, 7002, 'Khu A1', 'Bao bì nguyên vẹn', 'Nhập kho', '2024-05-21 09:00'),
    (8002, 7004, 'Khu B2', 'Thùng móp nhẹ', 'Kiểm tra kỹ + Nhập', '2024-05-21 09:00'),
    (8003, 7001, 'Khu C1', 'Đang tháo dỡ', 'Phân loại', '2024-05-21 09:00'),
    (8004, 7003, 'Khu A2', 'Chờ xe nâng', 'Sắp xếp pallet', '2024-05-21 09:00'),
    (8005, 7005, 'Khu D1', 'Sai mã hàng', 'Trả về NCC', '2024-05-21 09:00');
    
INSERT INTO transaction_logs (log_id, detail_id, employee_id, log_time, note) VALUES
	(1, 8003, 1, '2024-05-20 09:05', 'Bắt đầu dỡ hàng'),
    (2, 8001, 2, '2024-05-20 10:05', 'Hoàn tất nhập kho'),
    (3, 8004, 3, '2024-05-20 11:10', 'Đang vận chuyển nội bộ'),
    (4, 8002, 5, '2024-05-21 08:10', 'Chờ phê duyệt ngoại lệ'),
    (5, 8005, 4, '2024-05-21 09:05', 'Hủy do sai mã');
    
-- Câu 2 – UPDATE & DELETE 
/*
Viết câu lệnh tăng 10% số lượng (quantity) cho các phiếu kho thỏa mãn đồng thời:
Có trạng thái “Completed”.
Thuộc sản phẩm có năm sản xuất < 2000
*/
UPDATE stock_orders 
SET quantity = quantity * 1.1
WHERE status = 'Completed';

/*
Viết câu lệnh xóa các bản ghi trong transaction_logs thỏa mãn:
Có log_time trước ngày 20/05/2024
*/
DELETE FROM transaction_logs
WHERE DATE(log_time) < '2024-05-20';

-- PHẦN 3: TRUY VẤN CƠ BẢN
/*
Câu 1 (5 điểm): Liệt kê các thông tin nhân viên gồm full_name, role và performance_score của những nhân viên có điểm số lớn hơn 4.7 hoặc thuộc chức vụ “Thủ kho”.
*/
SELECT full_name, role, performance_score 
FROM employees 
WHERE performance_score > 4.7 OR role = 'Thủ kho';

/*
Câu 2 (5 điểm): 
Liệt kê các thông tin sản phẩm gồm product_name và sku_code của những sản phẩm có ngày sản xuất trong khoảng từ 1998-01-01 đến 2001-12-31 
và mã vạch bắt đầu bằng “L”.
*/
SELECT product_name, sku_code
FROM products  
WHERE (manufacture_date BETWEEN '1998-01-01' AND '2001-12-31') AND (sku_code LIKE 'L%');

/*
Câu 3 (5 điểm): Liệt kê các phiếu kho gồm order_id, order_time và quantity, 
trong đó danh sách được sắp xếp theo quantity giảm dần và chỉ hiển thị 2 phiếu ở trang thứ hai.
*/
SELECT order_id, order_time, quantity 
FROM stock_orders 
ORDER BY quantity DESC 
LIMIT 3 OFFSET 3;

-- PHẦN 4: TRUY VẤN NÂNG CAO
/*
Câu 1 (5 điểm): Liệt kê các thông tin xử lý kho gồm tên sản phẩm, họ tên nhân viên, chức vụ, 
số lượng và thời gian tạo phiếu, với dữ liệu được lấy từ các bảng liên quan trong hệ thống.
*/

SELECT P.product_name, E.full_name, E.role, SO.quantity, SO.order_time
FROM stock_orders SO
JOIN products P ON P.product_id = SO.product_id
JOIN employees E ON E.employee_id = SO.employee_id;

/*
Câu 2 (5 điểm): Liệt kê các thông tin nhân viên gồm họ tên nhân viên và tổng số lượng hàng hóa mà nhân viên đó đã xử lý 
(chỉ tính phiếu Completed), chỉ hiển thị những nhân viên có tổng số lượng lớn hơn 500.
*/
SELECT E.full_name, SUM(SO.quantity) AS sum_product 
FROM stock_orders SO 
JOIN employees E ON E.employee_id = SO.employee_id
WHERE SO.status = 'Completed' 
GROUP BY E.full_name
HAVING SUM(SO.quantity) > 500;

/*
Câu 3 (5 điểm): Liệt kê các thông tin nhân viên gồm employee_id, full_name và performance_score của những nhân viên có điểm đánh giá KPI cao nhất.
*/
SELECT employee_id, full_name, performance_score
FROM employees
ORDER BY performance_score DESC
LIMIT 1;

-- PHẦN 5: INDEX & VIEW 
/*
Câu 1 (5 điểm): Tạo một chỉ mục (index) trên bảng stock_orders dựa trên hai thông tin là trạng thái phiếu và số lượng nhằm phục vụ việc tối ưu truy vấn.
*/
CREATE INDEX idx_status_quantity ON stock_orders(status, quantity);

/*
Câu 2 (5 điểm): Tạo một khung nhìn (view) dữ liệu hiển thị họ tên nhân viên, tổng số phiếu kho mà nhân viên đã nhận và tổng số lượng hàng hóa mà nhân viên đó đã xử lý, 
trong đó không tính các phiếu bị hủy (Cancelled).
*/
CREATE VIEW view_employee_stockOrders_quantity AS
SELECT E.full_name, COUNT(SO.employee_id) total_orders, SUM(SO.quantity) total_quantity
FROM stock_orders SO
JOIN products P ON P.product_id = SO.product_id
JOIN employees E ON E.employee_id = SO.employee_id
WHERE status <> 'Cancelled'
GROUP BY E.full_name;

SELECT * FROM view_employee_stockOrders_quantity;

-- PHẦN 6: TRIGGER 
-- Câu 2:
DELIMITER //
CREATE TRIGGER trg_after_insert
AFTER INSERT ON stock_orders 
FOR EACH ROW 
BEGIN 
    
END //
DELIMITER ;


