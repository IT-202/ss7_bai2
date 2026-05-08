USE dtb_ss7;

-- "Derived Table" là bảng tạm được tạo ra từ một subquery trong mệnh đề FROM.
-- SQL bắt buộc phải đặt alias vì hệ quản trị cần một tên đại diện để tham chiếu và xử lý bảng tạm đó trong truy vấn ngoài.

-- Câu lệnh đúng
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;