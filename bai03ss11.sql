DELIMITER //

CREATE PROCEDURE Calculate_Final_Cost(
    IN p_tong_chi_phi DECIMAL(15,2),
    IN p_dien_benh_nhan VARCHAR(20),
    OUT p_so_tien_phai_thu DECIMAL(15,2),
    OUT p_thong_bao VARCHAR(255)
)
BEGIN
    -- Kiểm tra tính hợp lệ của chi phí
    IF p_tong_chi_phi < 0 THEN
        SET p_so_tien_phai_thu = 0;
        SET p_thong_bao = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        -- Tính toán dựa trên diện bệnh nhân
        IF p_dien_benh_nhan = 'BHYT' THEN
            SET p_so_tien_phai_thu = p_tong_chi_phi * 0.20;
        ELSEIF p_dien_benh_nhan = 'VIP' THEN
            SET p_so_tien_phai_thu = p_tong_chi_phi * 0.90;
        ELSE
            -- Mặc định là THUONG đóng 100%
            SET p_so_tien_phai_thu = p_tong_chi_phi;
        END IF;
        --  Gán thông báo thành công
        SET p_thong_bao = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;
/*
Cấu trúc tham số
Đầu vào (IN): Tổng chi phí (Số), Diện bệnh nhân (Chuỗi: BHYT/VIP/THUONG).
Đầu ra (OUT): Số tiền phải thu (Số), Thông báo (Chuỗi trạng thái).
. Giải pháp & Các bước thực hiện
Sử dụng Stored Procedure với cấu trúc rẽ nhánh IF...ELSE:
Bước 1 (Bắt lỗi): Nếu Tổng chi phí < 0 -> Gán tiền = 0, Thông báo = "Lỗi: Chi phí không hợp lệ" và kết thúc.
Bước 2 (Tính toán): Nếu hợp lệ, tính số tiền phải thu:
BHYT: 20% tổng chi phí.
VIP: 90% tổng chi phí.
THUONG: 100% tổng chi phí
Bước 3 (Thành công): Gán Thông báo = "Đã tính toán xong".
*/