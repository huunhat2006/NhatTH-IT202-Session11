USE social_network_pro;
-- YÊU CẦU 2: Tạo Stored Procedure CalculatePostLikes
-- Input: p_post_id (Mã bài viết)
-- Output: total_likes (Tổng số like của bài đó)
DELIMITER //

DROP PROCEDURE IF EXISTS CalculatePostLikes //

CREATE PROCEDURE CalculatePostLikes(
    IN p_post_id INT,
    OUT total_likes INT
)
BEGIN
    -- Đếm số dòng trong bảng likes có post_id trùng khớp
    -- và gán kết quả vào biến total_likes
    SELECT COUNT(*) INTO total_likes
    FROM likes
    WHERE post_id = p_post_id;
END //

DELIMITER ;

-- YÊU CẦU 3: Gọi thủ tục và Kiểm tra kết quả
-- Ví dụ: Tính like cho bài viết có ID = 101
-- Bước A: Khai báo biến để hứng kết quả trả về
SET @cnt = 0;

-- Bước B: Gọi thủ tục, truyền vào ID 101 và biến @cnt
CALL CalculatePostLikes(101, @cnt);

-- Bước C: Truy vấn biến @cnt để xem kết quả
SELECT @cnt AS Total_Likes_Post_101;


-- YÊU CẦU 4: Xóa thủ tục (Clean up)

DROP PROCEDURE IF EXISTS CalculatePostLikes;