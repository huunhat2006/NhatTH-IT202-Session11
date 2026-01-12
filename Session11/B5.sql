USE social_network_pro;

-- YÊU CẦU 2: Tạo thủ tục CalculateUserActivityScore

DELIMITER //

DROP PROCEDURE IF EXISTS CalculateUserActivityScore //

CREATE PROCEDURE CalculateUserActivityScore(
    IN p_user_id INT,
    OUT activity_score INT,
    OUT activity_level VARCHAR(50)
)
BEGIN
    DECLARE v_post_count INT DEFAULT 0;
    DECLARE v_comment_count INT DEFAULT 0;
    DECLARE v_like_received_count INT DEFAULT 0;

    SELECT COUNT(*) INTO v_post_count
    FROM posts
    WHERE user_id = p_user_id;

    SELECT COUNT(*) INTO v_comment_count
    FROM comments
    WHERE user_id = p_user_id;

    SELECT COUNT(*) INTO v_like_received_count
    FROM likes l
    JOIN posts p ON l.post_id = p.post_id
    WHERE p.user_id = p_user_id;

    SET activity_score = (v_post_count * 10) + (v_comment_count * 5) + (v_like_received_count * 3);

    CASE
        WHEN activity_score > 500 THEN 
            SET activity_level = 'Rất tích cực';
        WHEN activity_score >= 200 THEN 
            SET activity_level = 'Tích cực';
        ELSE 
            SET activity_level = 'Bình thường';
    END CASE;

END //

DELIMITER ;

-- YÊU CẦU 3: Gọi thủ tục và Xem kết quả

SET @score = 0;
SET @level = '';

CALL CalculateUserActivityScore(1, @score, @level);

SELECT 
    1 AS User_ID,
    @score AS Activity_Score,
    @level AS Activity_Level;

-- YÊU CẦU 4: Xóa thủ tục (Clean up)
DROP PROCEDURE IF EXISTS CalculateUserActivityScore;