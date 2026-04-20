/*
Bản vẽ Logic (Mổ xẻ Bẫy): Giải thích ngắn gọn vì sao việc sử dụng toán tử OR cho yêu cầu số 3 lại dễ làm hỏng toàn bộ điều kiện lọc của yêu cầu 1 và 2. Kỹ thuật SQL nào (dấu gì) được dùng để khóa chặt bẫy này?
=> vì sql sẽ lấy gần hết bảng vì sql đang hiểu là lấy ra dữ liệu thỏa mãn 1 trong các đkiện.Dấu ngoặc đơn () chính là công cụ để tách biệt giữa "Điều kiện bắt buộc chung" và "Các lựa chọn riêng lẻ".
*/

/*
Công thức tính OFFSET cho Trang 3
Với trang $n = 3$ và số dòng mỗi trang 
OFFSET = (3 - 1) * 20 = 40
*/

SELECT 
    order_id, 
    total_amount, 
    status, 
    note, 
    user_id,
    CASE 
        WHEN total_amount > 4000000 THEN 'Danger'
        ELSE 'Normal'
    END AS alert_level
FROM Orders
WHERE 
    total_amount BETWEEN 2000000 AND 5000000
    AND status <> 'CANCELLED'
    AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;