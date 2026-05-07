-- Derived Table (Bảng dẫn xuất) là gì?
-- Khi bạn đặt một câu lệnh SELECT bên trong mệnh đề FROM của một câu lệnh SELECT khác, kết quả trả về của câu lệnh bên trong đó được gọi là một Derived Table. Hãy tưởng tượng nó như một "bảng tạm thời" chỉ tồn tại trong bộ nhớ khi câu lệnh đang chạy.

-- Tại sao chuẩn SQL bắt buộc phải có Alias (Bí danh)?
-- Lỗi "Every derived table must have its own alias" xuất hiện vì MySQL (và hầu hết các hệ quản trị CSDL) không thể tham chiếu đến một bảng không có tên.
-- Tính định danh: Khi bạn thực hiện SELECT SUM(total_spent) FROM (...), SQL cần biết cái đống dữ liệu trong ngoặc kia tên là gì để nó "trỏ" vào. Nếu không có tên, hệ thống sẽ coi đó là một đối tượng vô danh và từ chối xử lý.
-- Tránh xung đột: Trong các câu lệnh phức tạp hơn (như JOIN nhiều bảng dẫn xuất), việc đặt tên (Alias) giúp SQL phân biệt được cột total_spent này thuộc về bảng dẫn xuất nào.

-- Câu lệnh SQL đúng:
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_customers; 
-- 'vip_customers' chính là Alias giúp sửa lỗi