DROP DATABASE IF EXISTS `mis_analytics`;
CREATE DATABASE `mis_analytics`;
USE `mis_analytics`;

CREATE TABLE beneficiaries (
    household_id VARCHAR(20) PRIMARY KEY,
    district VARCHAR(50),
    block_name VARCHAR(50),
    village VARCHAR(50),
    head_name VARCHAR(50),
    baseline_income INT,
    enrollment_date DATE,
    graduation_target_date DATE,
    status VARCHAR(20) -- Active, Graduated, Dropped
);

CREATE TABLE interventions (
    intervention_id INT PRIMARY KEY,
    intervention_name VARCHAR(50),  -- Livelihood Training, Asset Transfer, Cash Support
    category VARCHAR(30)
);

CREATE TABLE household_interventions (
    household_id VARCHAR(20),
    intervention_id INT,
    intervention_date DATE,
    FOREIGN KEY (household_id) REFERENCES beneficiaries(household_id),
    FOREIGN KEY (intervention_id) REFERENCES interventions(intervention_id)
);

CREATE TABLE field_staff (
    staff_id VARCHAR(10) PRIMARY KEY,
    staff_name VARCHAR(50),
    block VARCHAR(50)
);

CREATE TABLE field_visits (
    visit_id SERIAL PRIMARY KEY,
    household_id VARCHAR(20),
    staff_id VARCHAR(10),
    visit_date DATE,
    visit_type VARCHAR(30),  -- Monitoring, Training, Follow-up
    notes TEXT,
    FOREIGN KEY (household_id) REFERENCES beneficiaries(household_id),
    FOREIGN KEY (staff_id) REFERENCES field_staff(staff_id)
);

CREATE TABLE income_tracking (
    record_id SERIAL PRIMARY KEY,
    household_id VARCHAR(20),
    recorded_date DATE,
    monthly_income INT,
    FOREIGN KEY (household_id) REFERENCES beneficiaries(household_id)
);


INSERT INTO beneficiaries VALUES
('HH001','EKH','Mawlai','Umshing','A Kharlor',2500,'2024-01-01','2025-01-01','Active'),
('HH002','EKH','Mawlai','Mawroh','B Pdah',3000,'2024-02-01','2025-02-01','Active'),
('HH003','EKH','Mawlai','Nongkohlew','C Lyngdoh',2000,'2024-01-15','2025-01-15','Dropped'),
('HH004','EKH','Mawpat','Siejiong','D Nongbri',3500,'2024-02-10','2025-02-10','Active'),
('HH005','EKH','Mawpat','Mawkasiang','E Rynghang',2000,'2023-11-20','2024-11-20','Graduated'),
('HH006','EKH','Mawpat','Itshyrwat','F Warbah',2500,'2024-01-15','2025-01-15','Active'),
('HH007','EKH','Mawryngkneng','Smit','G Sawkmie',3000,'2024-03-10','2025-03-10','Active'),
('HH008','EKH','Mawryngkneng','Diengpasoh','H Gatphoh',2500,'2023-04-20','2024-04-20','Graduated'),
('HH009','EKH','Mawryngkneng','Mawryngkneng','I Kurbah',3500,'2024-01-06','2025-01-06','Active'),
('HH010','EKH','Mylliem','Mawiong','J Nongkhlaw',3000,'2024-06-10','2025-06-10','Active'),
('HH011','EKH','Mylliem','Baniun','K Syiemiong',2000,'2023-07-20','2024-07-20','Graduated'),
('HH012','EKH','Mylliem','Nongpiur','L Lyngdoh',2000,'2024-08-20','2025-08-20','Dropped');

INSERT INTO interventions VALUES
(1,'Livelihood Training','Capacity Building'),
(2,'Asset Transfer','Economic Support'),
(3,'Cash Support','Financial Inclusion');

INSERT INTO household_interventions VALUES
('HH001',1,'2024-04-01'),
('HH001',2,'2024-06-15'),
('HH002',1,'2024-03-05'),
('HH002',2,'2024-08-01'),
('HH003',3,'2024-02-10'),
('HH004',1,'2024-02-28'),
('HH004',3,'2024-10-10'),
('HH005',2,'2023-12-10'),
('HH006',1,'2024-04-10'),
('HH006',3,'2024-05-20'),
('HH007',1,'2024-06-09'),
('HH007',2,'2024-08-13'),
('HH007',3,'2024-10-10'),
('HH008',3,'2023-07-19'),
('HH009',1,'2024-02-15'),
('HH009',2,'2024-08-05'),
('HH010',2,'2024-07-12'),
('HH010',3,'2024-09-26'),
('HH011',1,'2023-10-21'),
('HH011',3,'2024-02-02'),
('HH012',3,'2024-11-17');

INSERT INTO field_staff VALUES
('FS01','AB','Mawlai'),
('FS02','CD','Mawpat'),
('FS03','EF','Mawryngkneng'),
('FS04','GH','Mylliem');

INSERT INTO field_visits (household_id, staff_id, visit_date, visit_type, notes) VALUES
('HH001','FS01','2024-08-01','Monitoring','Income improving'),
('HH001','FS01','2024-12-15','Follow-up','Needs market linkage'),
('HH002','FS01','2024-09-05','Monitoring','Training completed'),
('HH002','FS01','2025-01-01','Monitoring','Graduation review'),
('HH003','FS01','2024-06-10','Follow-up','Non-operational'),
('HH004','FS02','2024-08-28','Monitoring','Risk Mitigation'),
('HH004','FS02','2025-01-10','Monitoring','Training completed'),
('HH005','FS02','2024-09-10','Monitoring','Income improving'),
('HH006','FS02','2024-09-10','Follow-up','Needs market linkage'),
('HH006','FS02','2024-10-20','Monitoring','Training completed'),
('HH007','FS03','2024-06-09','Follow-up','Needs market linkage'),
('HH007','FS03','2024-08-13','Monitoring','Training completed'),
('HH007','FS03','2024-12-10','Monitoring','Graduation review'),
('HH008','FS03','2024-01-19','Follow-up','Income improving'),
('HH009','FS03','2024-08-15','Monitoring','Training completed'),
('HH009','FS03','2024-12-05','Follow-up','Income improving'),
('HH010','FS04','2024-12-12','Follow-up','Needs market linkage'),
('HH010','FS04','2025-01-26','Follow-up','Graduation review'),
('HH011','FS04','2023-10-21','Monitoring','Training completed'),
('HH011','FS04','2024-02-02','Monitoring','Graduation review'),
('HH012','FS04','2024-11-17','Follow-up','Non-operational');

INSERT INTO income_tracking (household_id, recorded_date, monthly_income) VALUES
('HH001','2024-08-01',3000),
('HH001','2024-12-15',3500),
('HH002','2024-09-05',3200),
('HH002','2025-01-01',4500),
('HH003','2024-06-10',2000),
('HH004','2024-08-28',4200),
('HH004','2025-01-10',5000),
('HH005','2024-09-10',2800),
('HH006','2024-09-10',3000),
('HH006','2024-10-20',3800),
('HH007','2024-06-09',2700),
('HH007','2024-08-13',3400),
('HH007','2024-12-10',4500),
('HH008','2024-01-19',3000),
('HH009','2024-08-15',3800),
('HH009','2024-12-05',4400),
('HH010','2024-12-12',4000),
('HH010','2025-01-26',4500),
('HH011','2023-10-21',3200),
('HH011','2024-02-02',4500),
('HH012','2024-11-17',2000);
