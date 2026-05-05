USE SS10;

CREATE TABLE Pharmacy_Inventory (
	Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
	Drug_Name VARCHAR(255),
	Batch_Number VARCHAR(50),
	Expiry_Date DATE,
	Quantity INT
);

CREATE INDEX ind_pharmacy_inventory
ON Pharmacy_Inventory(Drug_Name,Expiry_Date);

-- Composite Index giúp giảm đáng kể số lượng bản ghi cần truy xuất -> tăng tốc độ truy vấn.
EXPLAIN ANALYZE
SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date = '2025-06-01';

-- % ở đầu -> MySQL không xác định được điểm bắt đầu trong index
-- Cấu trúc B-Tree chỉ hỗ trợ tìm kiếm từ trái sang phải
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%para%';

-- Giải pháp : Chuỗi có prefix cố định
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'para%';