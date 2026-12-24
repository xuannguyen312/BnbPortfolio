USE cyberbnb;

SET @email    = 'qa.xn+usera@test.com';
SET @userId   = 1;
SET @roomId   = 2;
SET @city     = 'Hồ Chí Minh';
SET @guests   = 2;
SET @checkIn  = '2027-02-01';
SET @checkOut = '2027-02-04';

-- A1
SELECT id, name, email, phone, birthday,
       CASE WHEN gender THEN 'Nam' ELSE 'Nữ' END AS gender,
       role
FROM NguoiDung
WHERE email = @email;

-- A2
SELECT p.id, p.tenPhong, p.khach AS maxGuests, p.giaTien AS pricePerNight
FROM Phong p
JOIN ViTri v ON v.id = p.maViTri
WHERE v.tinhThanh = @city
  AND p.khach >= @guests
ORDER BY p.id;

-- A3
SELECT id, tenPhong,
       CONCAT(khach, ' khách • ', phongNgu, ' phòng ngủ • ', giuong, ' giường • ', phongTam, ' phòng tắm') AS roomInfo,
       giaTien AS pricePerNight,
       CONCAT_WS(', ',
           CASE WHEN bep     THEN 'Bếp'      END,
           CASE WHEN wifi    THEN 'Wifi'     END,
           CASE WHEN tivi    THEN 'Tivi'     END,
           CASE WHEN dieuHoa THEN 'Điều hòa' END,
           CASE WHEN mayGiat THEN 'Máy giặt' END,
           CASE WHEN banLa OR banUi THEN 'Bàn là' END,
           CASE WHEN doXe    THEN 'Đỗ xe'    END,
           CASE WHEN hoBoi   THEN 'Hồ bơi'   END) AS amenities
FROM Phong
WHERE id = @roomId;

-- A4
SELECT id AS bookingId, maNguoiDung AS userId,
       DATE(ngayDen) AS checkIn, DATE(ngayDi) AS checkOut
FROM DatPhong
WHERE maPhong = @roomId
  AND ngayDen < @checkOut
  AND ngayDi  > @checkIn;

-- A5
SELECT d.id AS bookingId, p.tenPhong,
       DATE(d.ngayDen) AS checkIn, DATE(d.ngayDi) AS checkOut,
       DATEDIFF(d.ngayDi, d.ngayDen) AS nights,
       d.soLuongKhach AS guests,
       p.giaTien * DATEDIFF(d.ngayDi, d.ngayDen) + 8 AS totalUSD
FROM DatPhong d
JOIN Phong p ON p.id = d.maPhong
WHERE d.maNguoiDung = @userId
ORDER BY d.id DESC;

-- A6
SELECT COUNT(*) AS reviews,
       ROUND(AVG(saoBinhLuan), 2) AS avgStars
FROM BinhLuan
WHERE maPhong = @roomId;

-- A7
SELECT b.id AS reviewId, n.name AS reviewer, b.ngayBinhLuan AS reviewDate,
       b.saoBinhLuan AS stars, b.noiDung AS comment
FROM BinhLuan b
JOIN NguoiDung n ON n.id = b.maNguoiBinhLuan
WHERE b.maPhong = @roomId
ORDER BY b.ngayBinhLuan DESC
LIMIT 5;

-- B1
SELECT a.maPhong AS roomId,
       a.id AS booking1, DATE(a.ngayDen) AS in1, DATE(a.ngayDi) AS out1,
       b.id AS booking2, DATE(b.ngayDen) AS in2, DATE(b.ngayDi) AS out2
FROM DatPhong a
JOIN DatPhong b ON b.maPhong = a.maPhong
               AND b.id > a.id
               AND b.ngayDen < a.ngayDi
               AND b.ngayDi  > a.ngayDen
ORDER BY a.maPhong, a.id;

-- B2
SELECT id AS bookingId, maPhong AS roomId, maNguoiDung AS userId,
       DATE(ngayDen) AS checkIn, DATE(ngayDi) AS checkOut
FROM DatPhong
WHERE ngayDi <= ngayDen;

-- B3
SELECT d.id AS bookingId, d.maPhong AS roomId,
       p.khach AS maxGuests, d.soLuongKhach AS bookedGuests
FROM DatPhong d
JOIN Phong p ON p.id = d.maPhong
WHERE d.soLuongKhach > p.khach OR d.soLuongKhach < 1;

-- B4
SELECT id AS reviewId, maPhong AS roomId, maNguoiBinhLuan AS userId,
       saoBinhLuan AS stars
FROM BinhLuan
WHERE saoBinhLuan NOT BETWEEN 1 AND 5;

-- B5
SELECT id AS userId, email, phone, birthday,
       CONCAT_WS(', ',
           CASE WHEN email NOT LIKE '_%@_%._%'      THEN 'invalid email'   END,
           CASE WHEN birthday > CURDATE()           THEN 'future birthday' END,
           CASE WHEN phone NOT REGEXP '^0[0-9]{9}$' THEN 'invalid phone'   END) AS problem
FROM NguoiDung
WHERE email NOT LIKE '_%@_%._%'
   OR birthday > CURDATE()
   OR phone NOT REGEXP '^0[0-9]{9}$';
