SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);
-- Khi dùng IN, code của bạn sẽ cực kỳ linh hoạt. Dù sau này giảng viên A có mở thêm 10 khóa học nữa (subquery trả về 10 dòng), hay lỡ xóa bớt chỉ còn 1 khóa học (subquery trả về 1 dòng), thì toán tử IN vẫn sẽ xử lý mượt mà và không bao giờ làm sập màn hình của bộ phận Kế toán nữa.