USE social_network_pro;

-- YÊU CẦU 2: Viết Stored Procedure NotifyFriendsOnNewPost

DELIMITER //

DROP PROCEDURE IF EXISTS NotifyFriendsOnNewPost //

CREATE PROCEDURE NotifyFriendsOnNewPost(
    IN p_user_id INT,
    IN p_content TEXT
)
BEGIN
    DECLARE v_poster_name VARCHAR(100);

    -- 1. Lấy tên người đăng bài để ghép vào nội dung thông báo
    SELECT full_name INTO v_poster_name
    FROM users
    WHERE user_id = p_user_id;

    -- 2. Thêm bài viết mới vào bảng posts
    INSERT INTO posts (user_id, content) 
    VALUES (p_user_id, p_content);

    -- 3. Tạo thông báo hàng loạt cho tất cả bạn bè (Accepted)
    INSERT INTO notifications (user_id, type, content, is_read)
    SELECT 
        CASE 
            WHEN f.user_id = p_user_id THEN f.friend_id 
            ELSE f.user_id 
        END AS receiver_id, 
        'new_post',        
        CONCAT(v_poster_name, ' đã đăng một bài viết mới'),
        FALSE               
    FROM friends f
    WHERE (f.user_id = p_user_id OR f.friend_id = p_user_id)
      AND f.status = 'accepted'; 

END //

DELIMITER ;

-- YÊU CẦU 3: Gọi thủ tục (Test Case)

CALL NotifyFriendsOnNewPost(1, 'Mọi người ơi, cuối tuần này đi cafe không? ☕');

-- YÊU CẦU 4: Kiểm tra kết quả
SELECT * FROM posts WHERE user_id = 1 ORDER BY post_id DESC LIMIT 1;

SELECT * FROM notifications 
WHERE content LIKE '%Nguyễn Văn An đã đăng một bài viết mới%'
ORDER BY notification_id DESC;

-- YÊU CẦU 5: Xóa thủ tục (Clean up)
DROP PROCEDURE IF EXISTS NotifyFriendsOnNewPost;