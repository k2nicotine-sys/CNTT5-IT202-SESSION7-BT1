-- Câu SQL bị lỗi vì WHERE chạy trước GROUP BY nên không thể dùng hàm tổng hợp SUM(), do đó điều kiện SUM(total_price) > 0 phải chuyển sang HAVING.

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;