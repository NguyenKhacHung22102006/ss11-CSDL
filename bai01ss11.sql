CALL CalcelAppointment ('1')

DROP PROCEDURE IF EXISTS  CalcelAppointment
DELIMITER //
CREATE PROCEDURE  Calcel_Appointment(
	IN p_Appointment_id int 
)
BEGIN
    INSERT INTO Appointment (Appointment_id)
    VALUES (p_Appointment_id);
END //
DELIMITER //

/*
Câu lệnh UPDATE hiện tại đang thực hiện cập nhật mù (blind update) mà không kiểm tra trạng thái trước đó. Điều này dẫn đến lỗi logic nghiêm trọng: Hệ thống cho phép "Hủy" cả những lịch khám đã "Hoàn thành" (Completed) hoặc đang diễn ra, làm sai lệch hồ sơ bệnh án và dữ liệu doanh thu của phòng khám.
*/