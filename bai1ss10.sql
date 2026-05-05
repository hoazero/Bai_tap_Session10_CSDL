USE SS10;

CREATE TABLE Patients (
	Patient_ID INT PRIMARY KEY,
	Full_Name VARCHAR(100),
	Age INT,
	Room_Number INT,
	HIV_Status VARCHAR(50),
	Mental_Health_History VARCHAR(255)
);
INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES	(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
		(2, 'Hong Van', 40, 102, 'Positive', 'Anxiety'),
		(3, 'Cao Cường', 25, 103, 'Negative', 'None');

-- 1. Tạo View bảo mật 
CREATE VIEW patients_view 
AS SELECT Patient_ID, Full_Name, Age, Room_Number
FROM Patients 
WHERE Age >= 0 
WITH CHECK OPTION;

-- Thực hiện truy vấn SELECT qua View để xác nhận các cột nhạy cảm đã bị ẩn.
SELECT * FROM patients_view;

-- Thực hiện cập nhật tuổi hợp lệ (> 0) 
UPDATE patients_view
SET Age = 35
WHERE Patient_ID = 1;

-- Thực hiện cập nhật tuổi hợp lệ (< 0) 
UPDATE patients_view
SET Age = -5
WHERE Patient_ID = 1;