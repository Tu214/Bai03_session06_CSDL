create database session06_sql;
use session06_sql;


CREATE TABLE BookingHistory (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    status VARCHAR(20)
);

INSERT INTO BookingHistory (user_id, status) 
VALUES	(1,'COMPLETED'),
		(1,'COMPLETED'),
		(1,'COMPLETED'),
		(1,'COMPLETED'),
		(1,'CANCELLED'),
		(1,'CANCELLED'),
		(1,'CANCELLED'),
		(1,'CANCELLED'),
        (1,'CANCELLED'),
        (1,'CANCELLED'),
		
        (2,'COMPLETED'),
        (2,'COMPLETED'),
        (2,'CANCELLED'),
        (2,'CANCELLED');

/*
tưởng: Phép toán Đúng/Sai (0 và 1)
Trong lập trình, mọi điều kiện đều trả về một giá trị:

Đúng (True) tương đương với 1.

Sai (False) tương đương với 0.

Thay vì "đếm" (COUNT), chúng ta sẽ "cộng" (SUM) các điều kiện đó lại.

SUM(status = 'CANCELLED'):kiểm tra, nếu đúng là đơn hủy thì nó cộng thêm 1, nếu không phải nó cộng thêm 0.

Kết quả cuối cùng chính là số lượng đơn bị hủy.
*/

-- Triển khai
SELECT 
    user_id,
    COUNT(*) AS tong_don,
    SUM(status = 'CANCELLED') AS so_don_huy
FROM 
    BookingHistory
GROUP BY 
    user_id
HAVING 
    tong_don >= 10 AND so_don_huy > 5;