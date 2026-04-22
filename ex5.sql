/*
	Giải pháp kiến trúc: Tác dụng của Scalar Subquery trong SELECT
	Bản chất: Scalar Subquery (truy vấn con vô hướng) là một truy vấn luôn trả về đúng một dòng và một cột (một giá trị duy nhất). Trong trường hợp này, nó trả về giá trị trung bình của toàn bộ khóa học.
	Giải quyết bài toán: Khi đặt Scalar Subquery trong mệnh đề SELECT, cơ sở dữ liệu sẽ tính toán giá trị tổng quan này độc lập và áp dụng nó cho từng dòng của truy vấn chính. Điều này cho phép giữ nguyên vẹn chi tiết từng bản ghi (danh sách tên và giá của từng khóa học) ở truy vấn ngoài, đồng thời sử dụng được giá trị tổng hợp từ truy vấn con để thực hiện phép tính chênh lệch mà không cần dùng GROUP BY (tránh việc bị gộp thành 1 dòng).
*/

SELECT 
    title AS "Tên khóa học", 
    price AS "Giá khóa học", 
    -- Lấy giá của khóa học hiện tại TRỪ ĐI kết quả của câu lệnh tính giá trung bình
    price - (SELECT AVG(price) FROM courses) AS Price_Difference
FROM 
    courses;