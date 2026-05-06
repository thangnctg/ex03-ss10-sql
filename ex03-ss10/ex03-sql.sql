-- 1. Khoi tao cau truc bang va du lieu mau
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);

INSERT INTO Departments VALUES (1, 'Noi'), (2, 'Ngoai');
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);

-- 2. Tao View bao cao (Department_Revenue_View)
-- Ket noi thong tin tu cac bang de tinh tong benh nhan va tong doanh thu
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

-- 3. Kiem thu du lieu
-- Thuc hien truy van SELECT de xem ket qua bao cao
SELECT * FROM Department_Revenue_View;

-- Gia lap hanh vi update doanh thu truc tiep tren View (He thong se tu choi)
UPDATE Department_Revenue_View
SET Total_Revenue = 5000
WHERE Dept_Name = 'Noi';

/*
-Thiết kế luồng dữ liệu: Mình sử dụng phép JOIN giữa bảng Departments và Invoices (thông qua Dept_ID) và dùng hàm COUNT, SUM để tính toán.

-Tính toàn vẹn: Vì View này có sử dụng các hàm gom nhóm (GROUP BY, SUM, COUNT), 
nên về bản chất SQL sẽ không cho phép bạn UPDATE trực tiếp vào các cột tính toán này
điều này đảm bảo tính minh bạch như đề bài yêu cầu.