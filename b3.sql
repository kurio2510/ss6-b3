-- Thiết kế I/O & Luồng:
-- cần gom dữ liệu theo user_id, rồi tính 2 con số trong cùng 1 nhóm:
-- Tổng số đơn dùng COUNT(*)
-- Số đơn bị hủy phải lọc có điều kiện ngay trong lúc đếm
-- dùng CASE WHEN bên trong hàm tổng hợp

-- Với mỗi dòng:
-- Nếu status = 'CANCELLED' tính là 1
-- Ngược lại tính là 0
-- Sau đó SUM() lại ra tổng số đơn bị hủy

-- Triển khai:
SELECT user_id FROM Bookings
GROUP BY user_id
HAVING 
COUNT(*) >= 10 AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;