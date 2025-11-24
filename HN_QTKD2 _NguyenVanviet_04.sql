DROP DATABASE  HospitalManagement;
CREATE DATABASE HospitalManagement;
USE HospitalManagement;

-- TẠO BẢNG Patients
CREATE TABLE Patients (
    PatientId VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    DOB DATE,
    Gender ENUM('Nam', 'Nu') DEFAULT 'Nam',
    PhoneNumber VARCHAR(15) UNIQUE
);

-- TẠO BẢNG Doctors
CREATE TABLE Doctors (
    DoctorId VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Specialization VARCHAR(50),
    YearsOfExperience INT
);

-- TẠO BẢNG MedicalRecords (THỰC THỂ YẾU)
CREATE TABLE MedicalRecords (
    PatientId VARCHAR(10),
    DoctorId VARCHAR(10),
    ExamDate DATE,
    Diagnosis VARCHAR(255),
    Fee DECIMAL(10,2),
    PRIMARY KEY (PatientId, DoctorId),
    FOREIGN KEY (PatientId) REFERENCES Patients(PatientId),
    FOREIGN KEY (DoctorId) REFERENCES Doctors(DoctorId)
);

-- THÊM Patients
INSERT INTO Patients VALUES
('BN01', 'Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
('BN02', 'Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
('BN03', 'Le Van Cuong', '1985-08-20', 'Nam', '0903333333'),
('BN04', 'Pham Thi Dung', '2000-12-10', 'Nu', '0904444444'),
('BN05', 'Hoang Van Em', '1998-02-28', 'Nam', '0905555555');

-- THÊM Doctors
INSERT INTO Doctors VALUES
('BS01', 'Dr. House', 'Noi Khoa', 10),
('BS02', 'Dr. Strange', 'Ngoai Khoa', 15),
('BS03', 'Dr. Watson', 'Nhi Khoa', 5);

-- THÊM MedicalRecords
INSERT INTO MedicalRecords VALUES
('BN01', 'BS01', '2023-05-01', 'Viem Hong', 500.00),
('BN01', 'BS02', '2023-05-05', 'Gay Xuong', 1500.00),
('BN02', 'BS01', '2023-06-10', 'Cam Cum', 300.00),
('BN02', 'BS03', '2023-06-12', 'Sot Xuat Huyet', 800.00),
('BN03', 'BS02', '2023-07-01', 'Dau Ruot Thua', 2000.00),
('BN04', 'BS01', '2023-07-05', 'Dau Dau', 400.00),
('BN05', 'BS01', '2023-07-10', 'Roi loan tieu hoa', 450.00);

-- CẬP NHẬT KINH NGHIỆM BS01 THÀNH 12 NĂM
UPDATE Doctors
SET YearsOfExperience = 12
WHERE DoctorId = 'BS01';

-- SỬA CHUẨN ĐOÁN BN01 KHÁM BS02
UPDATE MedicalRecords
SET Diagnosis = 'Gay Xuong Tay'
WHERE PatientId = 'BN01' AND DoctorId = 'BS02';

-- XÓA HỒ SƠ KHÁM BN05 - BS01
DELETE FROM MedicalRecords
WHERE PatientId = 'BN05' AND DoctorId = 'BS01';

-- 1. DANH SÁCH BỆNH NHÂN NAM
SELECT PatientId, FullName, DOB
FROM Patients
WHERE Gender = 'Nam';

-- 2. BÁC SĨ CHUYÊN KHOA NGOẠI KHOA
SELECT DoctorId, FullName, Specialization
FROM Doctors
WHERE Specialization = 'Noi Khoa';

-- 3. LƯỢT KHÁM CÓ CHI PHÍ > 1000
SELECT PatientId, DoctorId, Fee
FROM MedicalRecords
WHERE Fee > 1000;

-- 4. TÌM BỆNH NHÂN CÓ TÊN CHỨA "THI"
SELECT *
FROM Patients
WHERE FullName LIKE '%Thi%';

-- 5. LƯỢT KHÁM SẮP XẾP THEO Fee GIẢM DẦN
SELECT *
FROM MedicalRecords
ORDER BY Fee DESC;

-- 6. THÔNG TIN BÁC SĨ ÍT KINH NGHIỆM NHẤT
SELECT *
FROM Doctors
ORDER BY YearsOfExperience ASC
LIMIT 1;

-- 1. ĐẾM SỐ LƯỢNG BỆNH NHÂN THEO TỪNG NĂM SINH
SELECT YEAR(DOB) AS NamSinh, COUNT(*) AS SoLuong
FROM Patients
GROUP BY YEAR(DOB);

-- 2. TỔNG DOANH THU THEO BÁC SĨ
SELECT DoctorId, SUM(Fee) AS TongDoanhThu
FROM MedicalRecords
GROUP BY DoctorId;

-- 3. LIỆT KÊ BÁC SĨ KHÁM >= 2 BỆNH NHÂN
SELECT DoctorId
FROM MedicalRecords
GROUP BY DoctorId
HAVING COUNT(DISTINCT PatientId) >= 2;
