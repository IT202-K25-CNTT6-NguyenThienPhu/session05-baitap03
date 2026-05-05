-- Dữ liệu đầu vào (Input): min_trust_score: Giá trị điểm tín nhiệm tối thiểu do Admin truyền vào

-- IF min_trust_score < 0 THEN
--    min_trust_score = 0;    --Chặn bẫy điểm âm và ép về giá trị hợp lệ nhỏ nhất
-- END IF
-- Sau đó mới gọi SQL với min_trust_score đã được kiểm tra
-- Call SQL với tham số min_trust_score đã sửa

SELECT
    driver_id,
    driver_name,
    trust_score,
    distance_km,
    phone,
    vehicle_type
FROM Drivers
WHERE status = 'AVAILABLE'
AND trust_score >= ?
ORDER BY distance_km ASC,
         trust_score DESC
LIMIT 10;