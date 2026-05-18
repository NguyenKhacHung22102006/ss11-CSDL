CALL AddInventory(10, -50);
/*
Lệnh UPDATE đang cộng trực tiếp tham số p_quantity vào tồn kho mà không kiểm tra tính hợp lệ. Khi tham số này là số âm, phép cộng biến thành phép trừ
*/
DROP PROCEDURE IF EXISTS AddInventory;
DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //
DELIMITER ;