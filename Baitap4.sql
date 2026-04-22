ALTER TABLE USERS ADD COLUMN Phone_new VARCHAR(15);
UPDATE USERS SET Phone_new = CAST(Phone AS CHAR);
SELECT Phone, Phone_new FROM USERS LIMIT 10;
ALTER TABLE USERS DROP COLUMN Phone;
ALTER TABLE USERS CHANGE Phone_new Phone VARCHAR(15);

-- ✔ Giải pháp 1: Sửa trực tiếp cột (in-place)
-- Dùng ALTER TABLE ... MODIFY
-- Đổi từ INT → VARCHAR(15) ngay trên cột cũ
-- ✔ Giải pháp 2: Tạo cột mới rồi thay thế
-- Thêm cột Phone_new VARCHAR(15)
-- Copy dữ liệu sang
-- Xóa cột cũ, đổi tên cột mới

-- | Tiêu chí                   | Giải pháp 1 (MODIFY)   | Giải pháp 2 (Thêm cột mới)    |
-- | -------------------------- | ---------------------- | ----------------------------- |
-- | Đơn giản                   | ✔ Rất đơn giản         | ❌ Phức tạp hơn                |
-- | Thời gian downtime         | ❌ Có thể lock bảng     | ✔ Giảm downtime               |
-- | An toàn dữ liệu            | ❌ Rủi ro cao nếu lỗi   | ✔ An toàn hơn (có backup tạm) |
-- | Dữ liệu đã mất số 0        | ❌ Không khôi phục được | ❌ Không khôi phục được        |
-- | Phù hợp hệ lớn (2M record) | ⚠️ Rủi ro              | ✔ Tốt hơn                     |
