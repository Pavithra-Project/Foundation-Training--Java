CREATE DATABASE HospDB;
USE HospitalDB;
CREATE TABLE wards (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100),
    capacity INT NOT NULL,
    occupied_beds INT NOT NULL DEFAULT 0
) ENGINE = InnoDB;
INSERT INTO wards
(ward_id, ward_name, capacity, occupied_beds)
VALUES
(1, 'General Ward', 5, 3),
(2, 'ICU', 3, 2),
(3, 'Emergency Ward', 4, 1),
(4, 'Pediatric Ward', 6, 4),
(5, 'Maternity Ward', 4, 2);
CREATE TABLE admissions (
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    ward_id INT NOT NULL,
    admission_date DATE NOT NULL,
    admission_status VARCHAR(20) DEFAULT 'Admitted',

    FOREIGN KEY (ward_id)
        REFERENCES wards(ward_id)
) ENGINE = InnoDB;
INSERT INTO admissions
(patient_name, ward_id, admission_date, admission_status)
VALUES
('Arun', 1, '2026-12-20', 'Admitted'),
('Priya', 1, '2026-12-21', 'Admitted'),
('Kumar', 1, '2026-12-22', 'Admitted'),

('Divya', 2, '2026-12-22', 'Admitted'),
('Rahul', 2, '2026-12-23', 'Admitted'),

('Meena', 3, '2026-12-23', 'Admitted'),

('Suresh', 4, '2026-12-24', 'Admitted'),
('Anu', 4, '2026-12-25', 'Admitted'),
('Vijay', 4, '2026-12-26', 'Admitted'),
('Kavya', 4, '2026-12-27', 'Admitted'),

('Ravi', 5, '2026-12-27', 'Admitted'),
('Nisha', 5, '2026-12-28', 'Admitted');
CREATE TABLE admission_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    admission_id INT,
    patient_name VARCHAR(100),
    ward_id INT,
    action_type VARCHAR(20),
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;


delimiter $$
create trigger trg_hosp
before insert on admissions
for each row
begin
declare v_occ int;
declare v_cap int;
select occupied_beds,capacity into 
v_occ,v_cap from wards 
where ward_id=new.ward_id;

if v_occ>=v_cap then
signal sqlstate '45000'
set message_text='Admission rejected: Ward is full';
end if;
end $$
delimiter ;

INSERT INTO admissions
(patient_name, ward_id, admission_date)
VALUES
('Sanjay', 2, CURDATE());

UPDATE wards
SET occupied_beds = capacity
WHERE ward_id = 2;

INSERT INTO admissions
(patient_name, ward_id, admission_date)
VALUES
('Karthik', 2, CURDATE());

----------- task 2 --------------------------------------------------------

DELIMITER $$
CREATE TRIGGER trg_after_admission_insert
AFTER INSERT ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit
    (
        admission_id, patient_name, ward_id,
        action_type, old_status, new_status,
        changed_by, changed_at
    )
    VALUES
    (
        NEW.admission_id, NEW.patient_name, NEW.ward_id,
        'INSERT', NULL, NEW.admission_status,
        CURRENT_USER(), NOW()
    );
END $$
DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_after_admission_update
AFTER UPDATE ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit
    (
        admission_id, patient_name, ward_id,
        action_type, old_status, new_status,
        changed_by, changed_at
    )
    VALUES
    (
        NEW.admission_id, NEW.patient_name, NEW.ward_id,
        'UPDATE', OLD.admission_status, NEW.admission_status,
        CURRENT_USER(), NOW()
    );
END $$

DELIMITER ;


DELIMITER $$

CREATE TRIGGER trg_after_admission_delete
AFTER DELETE ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit
    (
        admission_id, patient_name, ward_id,
        action_type, old_status, new_status,
        changed_by, changed_at
    )
    VALUES
    (
        OLD.admission_id, OLD.patient_name, OLD.ward_id,
        'DELETE', OLD.admission_status, NULL,
        CURRENT_USER(), NOW()
    );
END $$

DELIMITER ;

INSERT INTO admissions
(patient_name, ward_id, admission_date)
VALUES
('Ramesh', 3, CURDATE());
UPDATE admissions
SET admission_status = 'Discharged'
WHERE admission_id = 1;
DELETE FROM admissions
WHERE admission_id = 2;
SELECT * FROM admission_audit;
------- task 3 --------------------------------

SELECT ward_id, ward_name, capacity, occupied_beds
FROM wards;
UPDATE wards
SET occupied_beds = capacity
WHERE ward_id = 2;
INSERT INTO admissions
(patient_name, ward_id, admission_date)
VALUES
('Arun Kumar', 1, CURDATE()),
('Priya Devi', 2, CURDATE()),
('Ramesh', 3, CURDATE());

SELECT *
FROM admissions
WHERE patient_name IN ('Arun Kumar', 'Priya Devi', 'Ramesh');
-------- task 4 ----------------------------
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    age INT CHECK (age > 0)
);
DELIMITER $$

CREATE PROCEDURE admit_patient(IN p_ward_id INT)
BEGIN
    DECLARE v_beds INT;

    SELECT capacity - occupied_beds
    INTO v_beds
    FROM wards
    WHERE ward_id = p_ward_id
    FOR UPDATE;

    IF v_beds > 0 THEN
        UPDATE wards
        SET occupied_beds = occupied_beds + 1
        WHERE ward_id = p_ward_id;
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No beds available';
    END IF;
END $$

DELIMITER ;
CALL admit_patient(2);
SELECT * FROM wards
WHERE ward_id = 2;

