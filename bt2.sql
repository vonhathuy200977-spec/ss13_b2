USE RikkeiClinicDB;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME,
    status VARCHAR(20)
);

INSERT INTO Appointments VALUES
(101, 1, 11, '2026-05-20 08:00:00', 'Pending'),
(102, 2, 12, '2026-05-21 09:00:00', 'Completed'),
(103, 3, 11, '2026-05-22 10:00:00', 'Cancelled');

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    IF NEW.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Khong duoc phep thao tac tren lich kham nay';
    END IF;

END //

DELIMITER ;

DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Thất bại: Lịch khám đã hoàn thành (Completed) không được phép chỉnh sửa dữ liệu!';
    END IF;
END //

DELIMITER ;