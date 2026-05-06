-- HƯỚNG GIẢI QUYẾT
-- Dùng CASE WHEN để rẽ nhánh logic trực tiếp trong SELECT
-- Dùng COALESCE(total_orders, 0) để:
--    + Chuyển NULL → 0
--    + Đảm bảo mọi bản ghi đều được phân loại chính xác
-- Sắp xếp điều kiện từ cao xuống thấp để tránh overlap

-- LOGIC PHÂN LOẠI
-- > 500        → Kim Cương
-- 100 → 500    → Vàng
-- < 100        → Bạc

SELECT 
    user_name AS Ten_Khach_Hang,
    CASE
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;