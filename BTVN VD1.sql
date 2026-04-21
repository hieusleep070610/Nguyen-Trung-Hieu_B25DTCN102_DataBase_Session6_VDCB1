SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

-- Lỗi sai : Where không dùng được với hàm tổng hợp như SUM do Where chạy trước GROUP BY mà SUM chỉ chạy nếu hoạt động
-- độc lập hoặc kết hợp mệnh đề GROUP BY
-- Sửa

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;