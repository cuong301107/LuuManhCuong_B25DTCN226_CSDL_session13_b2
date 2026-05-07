-- b2
CALL AddInventory(10, -500);
-- giải thích
-- stock_quantity = stock_quantity + p_quantity
-- nên khi p_quantity là số âm, hệ thống sẽ trừ thẳng tồn kho,
--  không có bất kỳ kiểm tra hay chặn lỗi nào.

DROP PROCEDURE IF EXISTS AddInventory;
	DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'So luong nhap kho phai lon hon 0';
    ELSE
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //

DELIMITER ;
