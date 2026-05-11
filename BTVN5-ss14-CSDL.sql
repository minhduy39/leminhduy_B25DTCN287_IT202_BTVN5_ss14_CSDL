CREATE DATABASE btvn5_ss14;
USE btvn5_ss14;

-- PHẦN 1: KHỞI TẠO CẤU TRÚC BẢNG 

-- 1. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

-- 2. Bảng Nhân sự / Bác sĩ (Employees)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

-- 3. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- 4. Bảng Giường bệnh (Beds)
CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL, -- NULL nghĩa là giường trống
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5. Bảng Lịch khám (Appointments)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- 7. Bảng Kho Thuốc (Medicines)
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 8. Bảng Công nợ Bệnh nhân (Patient_Invoices)
CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 9. Bảng Sản phẩm (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 10. Bảng Dịch vụ khám (Services) 
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- 11. Bảng Ví điện tử (Wallets) 
CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Inactive'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 12. Bảng Lịch sử sử dụng dịch vụ (Service_Usages) 
CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- PHẦN 2: CHÈN DỮ LIỆU MẪU (TEST CASES)
-- Chèn Bệnh nhân
INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

-- Chèn Nhân sự 
INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

-- Chèn Khoa
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

-- Chèn Giường bệnh
INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),    -- Bệnh nhân 1 đang nằm giường 101 Khoa Ngoại
(201, 2, NULL), -- Giường 201 Khoa Nội đang trống
(301, 3, 2);    -- Bệnh nhân 2 đang nằm ICU

-- Chèn Lịch khám 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Chèn Thuốc
INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),  -- Tồn kho nhiều
(2, 'Panadol Extra', 5000, 5);         -- Tồn kho ít

-- Chèn Công nợ Bệnh nhân
INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00), -- Đã sửa: Nợ 1.5tr để test bài Giải phóng giường bệnh
(2, 0),
(3, 0);

-- Chèn Sản phẩm E-commerce 
INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

-- Chèn Dịch vụ
INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

-- Chèn Ví điện tử
INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),    -- Test Case 1: Đủ tiền thanh toán
(2, 50000.00, 'Active'),     -- Test Case 3: Cháy ví (Chỉ có 50k, không đủ khám 200k)
(3, 1000000.00, 'Inactive'); -- Test Case 2: Nhiều tiền nhưng thẻ bị khóa

-- Luồng xử lý:
	-- Bắt đầu: Tiếp tân gọi Master Procedure.
	-- Chốt 1: Kiểm tra bệnh nhân có đang nội trú không? (Nếu có -> ROLLBACK).
	-- Chốt 2: Gọi Slave Procedure tìm giường. (Nếu NULL -> ROLLBACK).
	-- Thực thi: INSERT Lịch khám -> UPDATE trạng thái Giường.
	-- Kết thúc: COMMIT nếu không có lỗi hệ thống.

-- Thiết kế giao tiếp
	-- Slave Procedure (FindAvailableBed): Sử dụng tham số OUT cho p_bed_id.
		-- Nếu tìm thấy: Gán ID giường vào tham số này.
		-- Nếu không thấy: Gán giá trị NULL.
    -- Master Procedure (ExecutePatientAdmission): Sau khi gọi Slave, Master sẽ kiểm tra biến "hứng" kết quả. Nếu biến đó là NULL,
    -- Master chủ động ra lệnh ROLLBACK và phát tín hiệu lỗi (SIGNAL).   
    
-- Triển khai code
DELIMITER //

CREATE PROCEDURE FindAvailableBed(
    IN p_dept_id INT,
    OUT p_bed_id INT
)
BEGIN
    -- Tìm giường đầu tiên còn trống (patient_id IS NULL) trong khoa yêu cầu
    SELECT bed_id INTO p_bed_id
    FROM Beds
    WHERE dept_id = p_dept_id AND patient_id IS NULL
    LIMIT 1;
END //

CREATE PROCEDURE ExecutePatientAdmission(
    IN p_patient_id INT,
    IN p_doctor_id INT,
    IN p_dept_id INT,
    IN p_appointment_date DATETIME,
    OUT p_status_message VARCHAR(255)
)
BEGIN
    DECLARE v_bed_id INT DEFAULT NULL;
    DECLARE v_is_inpatient INT DEFAULT 0;
    DECLARE v_dept_exists INT DEFAULT 0;
    DECLARE v_appointment_id INT;

    -- Bẫy lỗi hệ thống bất ngờ
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_status_message = 'Error: System error occurred during admission.';
    END;

    START TRANSACTION;

    -- KỊCH BẢN 4: Kiểm tra khoa có tồn tại không
    SELECT COUNT(*) INTO v_dept_exists FROM Departments WHERE dept_id = p_dept_id;
    IF v_dept_exists = 0 THEN
        SET p_status_message = 'Rejected: Department does not exist.';
        ROLLBACK;
    ELSE
        -- KỊCH BẢN 3: Kiểm tra bệnh nhân đang nội trú (đã có giường)
        SELECT COUNT(*) INTO v_is_inpatient FROM Beds WHERE patient_id = p_patient_id;
        IF v_is_inpatient > 0 THEN
            SET p_status_message = 'Rejected: Patient is already an inpatient.';
            ROLLBACK;
        ELSE
            -- Giao tiếp Procedure: Gọi Slave để tìm giường
            CALL FindAvailableBed(p_dept_id, v_bed_id);

            -- KỊCH BẢN 2: Kiểm tra hết giường
            IF v_bed_id IS NULL THEN
                SET p_status_message = 'Rejected: No available beds in this department.';
                ROLLBACK;
            ELSE
                -- KỊCH BẢN 1: Nhập viện thành công
                
                -- Tạo lịch khám mới (Tự sinh ID giả định bằng cách lấy MAX + 1 hoặc dùng AUTO_INCREMENT)
                -- Ở đây giả định ID là một số ngẫu nhiên cho ví dụ
                SET v_appointment_id = UNIX_TIMESTAMP(); 
                
                INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status)
                VALUES (v_appointment_id, p_patient_id, p_doctor_id, p_appointment_date, 'Pending');

                -- Cập nhật giường cho bệnh nhân
                UPDATE Beds 
                SET patient_id = p_patient_id 
                WHERE bed_id = v_bed_id;

                COMMIT;
                SET p_status_message = CONCAT('Success: Admitted to Bed ID ', v_bed_id);
            END IF;
        END IF;
    END IF;
END //

DELIMITER ;

-- kiểm thử;

SET @status = '';

-- Kịch bản 1: Nhập viện thành công (Bệnh nhân 3 vào khoa Nội - Khoa 2 đang có giường trống)
CALL ExecutePatientAdmission(3, 101, 2, '2026-05-15 14:00:00', @status);
SELECT @status AS 'Test 1 Result';

-- Kịch bản 2: Bẫy hết giường trống (Giả sử khoa 3 đã hết giường)
-- Lưu ý: Bạn có thể cập nhật các giường khoa 3 thành có chủ trước khi test
CALL ExecutePatientAdmission(3, 102, 3, '2026-05-15 15:00:00', @status);
SELECT @status AS 'Test 2 Result';

-- Kịch bản 3: Bẫy bệnh nhân đang nội trú (Bệnh nhân 1 đã có giường 101)
CALL ExecutePatientAdmission(1, 101, 2, '2026-05-15 16:00:00', @status);
SELECT @status AS 'Test 3 Result';

-- Kịch bản 4: Chuyển vào Khoa không tồn tại (Khoa 99)
CALL ExecutePatientAdmission(3, 101, 99, '2026-05-15 17:00:00', @status);
SELECT @status AS 'Test 4 Result';
        