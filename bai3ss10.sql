USE SS10;

-- Bằng Khoa 
CREATE TABLE Departments ( 
	Dept_ID INT PRIMARY KEY,
	Dept_Name VARCHAR(100) 
);

-- Bằng Hóa đơn (Kết nôi bệnh nhân và khoa)
CREATE TABLE Invoices ( 
	Invoice_ID INT PRIMARY KEY, 
	Patient_ID INT, 
	Dept_ID INT, Amount DECIMAL(10, 2) 
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100)
);

-- Dữ liệu mẫu
INSERT INTO Patients
VALUES (1, 'Nguyen Van A'),
       (2, 'Tran Thi B'),
       (3, 'Le Van C');

-- Chèn dữ liệu mâu
INSERT INTO Departments 
VALUES (1, 'Nội'), (2, 'Ngoại'); 

INSERT INTO Invoices 
VALUES 	(101, 1, 1, 500.00), 
		(102, 2, 1, 300.00), 
		(103, 3, 2,1000.00);

SELECT d.Dept_Name, p.Full_Name, i.Amount
FROM Departments d
JOIN Invoices i 
ON d.Dept_ID = i.Dept_ID
JOIN Patients p 
ON p.Patient_ID = i.Patient_ID;

CREATE VIEW Department_Revenue_View 
AS SELECT 
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Invoices i 
ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Total_Revenue = 9999
WHERE Dept_Name = 'Nội';
-- Lỗi vì :View chứa SUM() (aggregate),GROUP BY