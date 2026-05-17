-- PHAN A: TAI HIEN LOI VA PHAN TICH

UPDATE Appointments
SET appointment_date = '2024-01-10 08:00:00'
WHERE appointment_id = 104;
-- Trigger cu bi sai logic vi:
-- OLD.appointment_date la ngay cu
-- NEW.appointment_date la ngay moi
-- Trigger cu:
-- IF OLD.appointment_date < NOW() THEN
-- He thong dang kiem tra ngay cu co trong qua khu hay khong
-- Trong khi yeu cau dung phai kiem tra ngay moi
-- Vi vay nguoi dung van co the doi lich ve qua khu
-- neu ngay cu van lon hon NOW()

-- PHAN B: SUA TRIGGER DUNG LOGIC

DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER //
CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong duoc doi lich ve thoi diem trong qua khu';
    END IF;
END //
DELIMITER ;