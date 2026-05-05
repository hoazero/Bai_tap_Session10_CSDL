use ss10;

-- Xóa bảng nếu đã tồn tại (tránh lỗi khi chạy lại)
DROP VIEW IF EXISTS ER_Dashboard_View;
DROP TABLE IF EXISTS Vitals_Logs;
DROP TABLE IF EXISTS Patients;

CREATE TABLE Patients (
    Patient_ID CHAR(5) PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Admission_Time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Vitals_Logs (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID CHAR(5),
    Heart_Rate INT CHECK (Heart_Rate > 0),
    Blood_Pressure VARCHAR(10),
    Record_Time DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

CREATE INDEX idx_patient_time
ON Vitals_Logs(Patient_ID, Record_Time);

INSERT INTO Patients (Patient_ID, Full_Name) VALUES
('BN001', 'Nguyen Van A'),
('BN002', 'Tran Thi B'),
('BN003', 'Le Van C'),
('BN004', 'Pham Thi D'),
('BN005', 'Hoang Van E');

INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time) VALUES
('BN001', 80, '120/80', NOW() - INTERVAL 10 MINUTE),
('BN001', 130, '140/90', NOW() - INTERVAL 2 MINUTE),

('BN002', 60, '110/70', NOW() - INTERVAL 5 MINUTE),

('BN003', 45, '100/60', NOW() - INTERVAL 1 MINUTE),

('BN004', 100, '130/85', NOW() - INTERVAL 3 MINUTE);

-- BN005 chưa có dữ liệu (test Pending)
-- COALESCE trả về giá trị KHÔNG NULL đầu tiên trong danh sách
CREATE VIEW ER_Dashboard_View AS
SELECT 
    p.Patient_ID,
    p.Full_Name,
    
    COALESCE(v.Heart_Rate, 'Pending') AS Heart_Rate,
    v.Blood_Pressure,
    v.Record_Time,
    
    CASE 
        WHEN v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
        WHEN v.Heart_Rate IS NULL THEN 'Pending'
        ELSE 'STABLE'
    END AS Urgency_Level

FROM Patients p

LEFT JOIN Vitals_Logs v 
ON p.Patient_ID = v.Patient_ID
AND v.Record_Time = (
    SELECT MAX(v2.Record_Time)
    FROM Vitals_Logs v2
    WHERE v2.Patient_ID = p.Patient_ID
);

SELECT * FROM ER_Dashboard_View;

-- Thử INSERT vào VIEW
INSERT INTO ER_Dashboard_View (Patient_ID, Full_Name)
VALUES ('BN999', 'Test User');

-- Thử UPDATE VIEW
UPDATE ER_Dashboard_View
SET Heart_Rate = 200
WHERE Patient_ID = 'BN001';