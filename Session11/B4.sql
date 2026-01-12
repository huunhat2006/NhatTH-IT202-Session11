USE social_network_pro;
-- YÊU CẦU 2: Tạo thủ tục CreatePostWithValidation
DELIMITER //

DROP PROCEDURE IF EXISTS CreatePostWithValidation //

CREATE PROCEDURE CreatePostWithValidation(
    IN p_user_id INT,
    IN p_content TEXT,
    OUT result_message VARCHAR(255)
)
BEGIN
    IF CHAR_LENGTH(p_content) < 5 THEN
        SET result_message = 'LỖI: Nội dung quá ngắn (cần ít nhất 5 ký tự).';
    ELSE
        INSERT INTO posts (user_id, content) 
        VALUES (p_user_id, p_content);
        
        SET result_message = 'THÀNH CÔNG: Bài viết đã được đăng.';
    END IF;
END //

DELIMITER ;
-- YÊU CẦU 3: Gọi thủ tục và Thử nghiệm các trường hợp
SET @msg = '';
CALL CreatePostWithValidation(1, 'Hi!', @msg);
SELECT @msg AS Ket_Qua_Test_1;

SET @msg = '';
CALL CreatePostWithValidation(1, 'Hôm nay trời đẹp quá!', @msg);
SELECT @msg AS Ket_Qua_Test_2;


-- YÊU CẦU 4: Kiểm tra lại dữ liệu trong bảng Posts
SELECT * FROM posts 
WHERE user_id = 1 
ORDER BY post_id DESC 
LIMIT 5;

-- YÊU CẦU 5: Xóa thủ tục (Clean up)
DROP PROCEDURE IF EXISTS CreatePostWithValidation;