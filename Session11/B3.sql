USE social_network_pro;
-- YÊU CẦU 2: Viết Stored Procedure CalculateBonusPoints
-- Input: p_user_id
-- InOut: p_bonus_points (Vừa nhận điểm gốc, vừa trả về điểm mới)
DELIMITER //

DROP PROCEDURE IF EXISTS CalculateBonusPoints //

CREATE PROCEDURE CalculateBonusPoints(
    IN p_user_id INT,
    INOUT p_bonus_points INT
)
BEGIN
    DECLARE v_post_count INT DEFAULT 0;

    -- 1. Đếm số bài viết của user và lưu vào biến v_post_count
    SELECT COUNT(*) INTO v_post_count
    FROM posts
    WHERE user_id = p_user_id;

    -- 2. Kiểm tra điều kiện và cộng điểm vào tham số INOUT
    IF v_post_count >= 20 THEN
        SET p_bonus_points = p_bonus_points + 100;
    ELSEIF v_post_count >= 10 THEN
        SET p_bonus_points = p_bonus_points + 50;
    END IF;
    
END //

DELIMITER ;

-- YÊU CẦU 3 & 4: Gọi thủ tục và Xem kết quả

-- Bước A: Khởi tạo điểm ban đầu (Ví dụ: 100 điểm)
SET @my_points = 100;

-- Bước B: Gọi thủ tục cho User có ID = 1 (Giả sử User này có nhiều bài viết)
CALL CalculateBonusPoints(1, @my_points);

-- Bước C: Xem kết quả biến @my_points sau khi thủ tục chạy xong
-- (Nếu User 1 có > 20 bài, kết quả sẽ là 200. Nếu > 10 bài, là 150)
SELECT @my_points AS Final_Bonus_Points;

-- YÊU CẦU 5: Xóa thủ tục (Clean up)

DROP PROCEDURE IF EXISTS CalculateBonusPoints;