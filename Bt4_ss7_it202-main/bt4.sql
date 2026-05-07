-- Lấy toàn bộ thông tin khóa học
SELECT * FROM Courses
-- Lọc ra những khóa học có ID KHÔNG NẰM TRONG danh sách bên dưới
WHERE id NOT IN (
    
    -- Subquery: Tạo danh sách các mã khóa học đã từng có người đăng ký
    SELECT course_id 
    FROM Enrollments
    
    -- BỘ LỌC CỨU MẠNG: Loại bỏ ngay lập tức các dòng "rác" bị trống mã khóa học (NULL)
    WHERE course_id IS NOT NULL
);

-- cách 2

-- Chọn tất cả thông tin từ bảng Courses (đặt bí danh 'c')
SELECT * FROM Courses c

-- Lọc ra những khóa học mà hệ thống KHÔNG TÌM THẤY người mua
WHERE NOT EXISTS (
    
    -- Trả về 1 nếu tìm thấy dữ liệu (Dùng SELECT 1 giúp tối ưu tốc độ quét)
    SELECT 1 
    FROM Enrollments e
    
    -- Điều kiện lồng tương quan: So khớp mã khóa học giữa bảng Enrollments và bảng Courses
    WHERE e.course_id = c.id
);