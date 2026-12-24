-- =====================================================================
-- CyberBnB – sample data (MySQL 8)
-- Run after 01_CyberBnB_Schema.sql.
-- Small, made-up data set modelled on what the QC site shows. It also
-- contains the defects found during testing, so the data checks in
-- 03_CyberBnB_Queries.sql (section B) return rows.
-- =====================================================================
USE cyberbnb;

INSERT INTO ViTri (id, tenViTri, tinhThanh, quocGia, hinhAnh) VALUES
 (1, 'Quận 1',     'Hồ Chí Minh', 'Việt Nam', 'https://airbnbnew.cybersoft.edu.vn/images/vt1.jpg'),
 (2, 'Cái Răng',   'Cần Thơ',     'Việt Nam', 'https://airbnbnew.cybersoft.edu.vn/images/vt2.jpg'),
 (3, 'Hòn Rùa',    'Nha Trang',   'Việt Nam', 'https://airbnbnew.cybersoft.edu.vn/images/vt3.jpg'),
 (4, 'Hoàn Kiếm',  'Hà Nội',      'Việt Nam', 'https://airbnbnew.cybersoft.edu.vn/images/vt4.jpg'),
 (5, 'Hòn Thơm',   'Phú Quốc',    'Việt Nam', 'https://airbnbnew.cybersoft.edu.vn/images/vt5.jpg'),
 (6, 'Langbiang',  'Đà Lạt',      'Việt Nam', 'https://airbnbnew.cybersoft.edu.vn/images/vt6.jpg');

-- khach, phongNgu, giuong, phongTam | giaTien | mayGiat, banLa, tivi, dieuHoa, wifi, bep, doXe, hoBoi, banUi | maViTri
INSERT INTO Phong (id, tenPhong, khach, phongNgu, giuong, phongTam, moTa, giaTien,
                   mayGiat, banLa, tivi, dieuHoa, wifi, bep, doXe, hoBoi, banUi, maViTri, hinhAnh) VALUES
 (1, 'NewApt D1 - Cozy studio - NU apt - 500m Bui Vien!', 3, 1, 1, 1, 'Studio gần phố đi bộ Bùi Viện.', 17,
     1, 0, 1, 1, 1, 1, 1, 0, 1, 1, 'phong1.jpg'),
 (2, 'STUDIO MỚI NETFLIX MIỄN PHÍ/ĐỖ XE MIỄN PHÍ',        2, 1, 1, 1, 'Không gian riêng để làm việc.', 21,
     1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 'phong2.jpg'),
 (3, 'Phòng sang trọng có ban công',                     2, 1, 1, 1, 'Ban công nhìn ra phố.', 28,
     1, 0, 1, 1, 1, 0, 1, 0, 1, 1, 'phong3.jpg'),
 (4, 'Phong Basic',                                      4, 3, 1, 2, 'Phong dep, day du tien nghi', 1166,
     1, 0, 1, 1, 1, 1, 0, 0, 0, 1, 'phong4.jpg'),
 (5, 'Homestay Cái Răng ven sông',                       4, 2, 2, 1, 'Gần chợ nổi Cái Răng.', 25,
     0, 0, 1, 1, 1, 1, 1, 0, 0, 2, 'phong5.jpg'),
 (6, 'Near Hon Chong - Quiet Seaview Studio to beach',   2, 1, 1, 1, 'Studio nhìn ra biển.', 30,
     1, 0, 1, 1, 1, 0, 0, 1, 0, 3, 'phong6.jpg'),
 (7, 'Căn hộ phố cổ Hoàn Kiếm',                          3, 1, 2, 1, 'Đi bộ 5 phút ra Hồ Gươm.', 35,
     1, 0, 1, 1, 1, 1, 0, 0, 1, 4, 'phong7.jpg'),
 (8, 'Villa Phú Quốc có hồ bơi',                         8, 4, 4, 3, 'Villa riêng có hồ bơi.', 250,
     1, 1, 1, 1, 1, 1, 1, 1, 1, 5, 'phong8.jpg');
-- Đà Lạt (id 6) has no room on purpose: search shows 'Không tìm thấy phòng phù hợp…'

INSERT INTO NguoiDung (id, name, email, password, phone, birthday, avatar, gender, role) VALUES
 (1, 'Nguyễn Văn A', 'qa.xn+usera@test.com',  '$2a$10$hashA', '0901234567', '1995-01-01', NULL,          FALSE, 'USER'), -- chose Nam, saved as Nữ (BUG-004)
 (2, 'Trần Thị B',   'qa.xn+userb@test.com',  '$2a$10$hashB', '0912345678', '1998-06-15', 'avatar2.jpg', FALSE, 'USER'),
 (3, 'Lê Văn C',     'qa.xn+userc@test.com',  '$2a$10$hashC', '0987654321', '1990-11-20', NULL,          TRUE,  'USER'),
 (4, 'Phạm Thị D',   'test@gmail',            '$2a$10$hashD', '0933445566', '2000-03-08', NULL,          FALSE, 'USER'), -- email without .com (BUG-006)
 (5, 'Hoàng Văn E',  'qa.xn+usere@test.com',  '$2a$10$hashE', '1234567890', '2026-12-24', NULL,          TRUE,  'USER'), -- phone not starting with 0, future birthday (BUG-012, BUG-011)
 (6, 'Võ Thị F',     'qa.xn+userf@test.com',  '$2a$10$hashF', '0977000111', '1985-09-30', NULL,          FALSE, 'USER');  -- no booking yet

INSERT INTO DatPhong (id, maPhong, ngayDen, ngayDi, soLuongKhach, maNguoiDung) VALUES
 (1,  3, '2027-02-01 00:00:00', '2027-02-04 00:00:00', 2, 1),  -- normal booking, 3 nights
 (2,  3, '2027-02-01 00:00:00', '2027-02-04 00:00:00', 2, 1),  -- same user, same dates again (BUG-001)
 (3,  3, '2027-02-02 00:00:00', '2027-02-03 00:00:00', 1, 2),  -- another user, overlapping dates (BUG-001)
 (4,  1, '2027-03-22 00:00:00', '2027-03-22 00:00:00', 1, 1),  -- 0 nights (BUG-003)
 (5,  6, '2028-07-03 00:00:00', '2028-07-01 00:00:00', 1, 3),  -- check-out before check-in (API BOOK_04)
 (6,  6, '2028-08-01 00:00:00', '2028-08-03 00:00:00', 3, 3),  -- 3 guests in a 2-guest room (API BOOK_06)
 (7,  2, '2026-11-10 00:00:00', '2026-11-13 00:00:00', 2, 2),  -- past stay
 (8,  4, '2026-12-01 00:00:00', '2026-12-08 00:00:00', 4, 3),  -- past stay, 7 nights
 (9,  5, '2027-01-15 00:00:00', '2027-01-18 00:00:00', 3, 2),
 (10, 7, '2027-04-30 00:00:00', '2027-05-03 00:00:00', 2, 3),
 (11, 8, '2027-06-10 00:00:00', '2027-06-14 00:00:00', 6, 1),
 (12, 2, '2027-02-20 00:00:00', '2027-02-22 00:00:00', 1, 5);

INSERT INTO BinhLuan (id, maPhong, maNguoiBinhLuan, ngayBinhLuan, noiDung, saoBinhLuan) VALUES
 (1, 2, 2, '2026-11-14 09:30:00', 'Phòng sạch sẽ, chủ nhà thân thiện.', 5),
 (2, 2, 1, '2026-12-23 10:00:00', 'Phòng sạch sẽ', 4),
 (3, 2, 1, '2026-12-23 10:05:00', 'a', 5),                      -- 1-character comment (REV-C02)
 (4, 2, 3, '2026-12-23 10:10:00', 'Không chấm sao', 0),         -- 0 stars accepted (BUG-010)
 (5, 4, 3, '2026-12-09 08:00:00', 'Rộng rãi, phù hợp gia đình.', 4),
 (6, 5, 2, '2027-01-19 12:00:00', 'View sông đẹp.', 5),
 (7, 1, 6, '2026-10-02 20:15:00', 'Hơi ồn vào buổi tối.', 3),
 (8, 6, 3, '2026-12-23 16:26:00', 'QA API zero star', 0);        -- created by the API suite (REV_03)
