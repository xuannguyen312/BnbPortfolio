-- =====================================================================
-- CyberBnB – database schema (MySQL 8)
-- Project : CyberSoftbnb room booking website (https://demo5.cybersoft.edu.vn)
-- Author  : Xuan Nguyen (QA)
-- Source  : tables and fields rebuilt from the back-end API responses
--           (https://airbnbnew.cybersoft.edu.vn). Field names are the API names.
-- Note    : the real database is not accessible to QA, so types and keys are
--           the tester's model of the data. Business rules that the system
--           does NOT enforce today are listed at the end and checked by the
--           queries in 03_CyberBnB_Queries.sql (section B).
-- =====================================================================

DROP DATABASE IF EXISTS cyberbnb;
CREATE DATABASE cyberbnb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cyberbnb;

-- ---------------------------------------------------------------------
-- 1. ViTri – locations (cities / areas shown in the search box)
--    API: /api/vi-tri
-- ---------------------------------------------------------------------
CREATE TABLE ViTri (
    id          INT           NOT NULL AUTO_INCREMENT,
    tenViTri    VARCHAR(255)  NOT NULL,              -- area name, e.g. 'Quận 1'
    tinhThanh   VARCHAR(255)  NOT NULL,              -- city / province, e.g. 'Hồ Chí Minh'
    quocGia     VARCHAR(255)  NOT NULL,              -- country, e.g. 'Việt Nam'
    hinhAnh     VARCHAR(500)  NULL,                  -- image URL
    PRIMARY KEY (id)
);

-- ---------------------------------------------------------------------
-- 2. NguoiDung – user accounts
--    API: /api/auth/signup, /api/auth/signin, /api/users
-- ---------------------------------------------------------------------
CREATE TABLE NguoiDung (
    id          INT           NOT NULL AUTO_INCREMENT,
    name        VARCHAR(255)  NOT NULL,
    email       VARCHAR(255)  NOT NULL,
    password    VARCHAR(255)  NOT NULL,
    phone       VARCHAR(20)   NULL,
    birthday    DATE          NULL,
    avatar      VARCHAR(500)  NULL,                  -- avatar image URL
    gender      BOOLEAN       NOT NULL,              -- TRUE = Nam (male), FALSE = Nữ (female)
    role        VARCHAR(10)   NOT NULL DEFAULT 'USER',
    PRIMARY KEY (id),
    UNIQUE KEY uq_nguoidung_email (email)            -- 'Email đã tồn tại !' on sign-up
);

-- ---------------------------------------------------------------------
-- 3. Phong – rooms for rent (belongs to one location)
--    API: /api/phong-thue
-- ---------------------------------------------------------------------
CREATE TABLE Phong (
    id          INT           NOT NULL AUTO_INCREMENT,
    tenPhong    VARCHAR(255)  NOT NULL,              -- room name
    khach       INT           NOT NULL,              -- max guests
    phongNgu    INT           NOT NULL,              -- bedrooms
    giuong      INT           NOT NULL,              -- beds
    phongTam    INT           NOT NULL,              -- bathrooms
    moTa        TEXT          NULL,                  -- description
    giaTien     INT           NOT NULL,              -- price per night (USD on the site)
    mayGiat     BOOLEAN       NOT NULL DEFAULT FALSE, -- washing machine
    banLa       BOOLEAN       NOT NULL DEFAULT FALSE, -- iron
    tivi        BOOLEAN       NOT NULL DEFAULT FALSE, -- TV
    dieuHoa     BOOLEAN       NOT NULL DEFAULT FALSE, -- air conditioner
    wifi        BOOLEAN       NOT NULL DEFAULT FALSE,
    bep         BOOLEAN       NOT NULL DEFAULT FALSE, -- kitchen
    doXe        BOOLEAN       NOT NULL DEFAULT FALSE, -- parking
    hoBoi       BOOLEAN       NOT NULL DEFAULT FALSE, -- swimming pool
    banUi       BOOLEAN       NOT NULL DEFAULT FALSE, -- iron (second flag used by the site)
    maViTri     INT           NOT NULL,              -- FK → ViTri.id
    hinhAnh     VARCHAR(500)  NULL,                  -- image URL
    PRIMARY KEY (id),
    CONSTRAINT fk_phong_vitri FOREIGN KEY (maViTri) REFERENCES ViTri (id)
);

-- ---------------------------------------------------------------------
-- 4. DatPhong – bookings (one user books one room for a date range)
--    API: /api/dat-phong
-- ---------------------------------------------------------------------
CREATE TABLE DatPhong (
    id            INT       NOT NULL AUTO_INCREMENT,
    maPhong       INT       NOT NULL,                -- FK → Phong.id
    ngayDen       DATETIME  NOT NULL,                -- check-in
    ngayDi        DATETIME  NOT NULL,                -- check-out
    soLuongKhach  INT       NOT NULL,                -- number of guests
    maNguoiDung   INT       NOT NULL,                -- FK → NguoiDung.id
    PRIMARY KEY (id),
    CONSTRAINT fk_datphong_phong     FOREIGN KEY (maPhong)     REFERENCES Phong (id),
    CONSTRAINT fk_datphong_nguoidung FOREIGN KEY (maNguoiDung) REFERENCES NguoiDung (id)
);

-- ---------------------------------------------------------------------
-- 5. BinhLuan – reviews (one user writes a comment with stars on one room)
--    API: /api/binh-luan
-- ---------------------------------------------------------------------
CREATE TABLE BinhLuan (
    id               INT       NOT NULL AUTO_INCREMENT,
    maPhong          INT       NOT NULL,             -- FK → Phong.id
    maNguoiBinhLuan  INT       NOT NULL,             -- FK → NguoiDung.id
    ngayBinhLuan     DATETIME  NOT NULL,             -- review date
    noiDung          TEXT      NOT NULL,             -- comment text
    saoBinhLuan      INT       NOT NULL,             -- stars
    PRIMARY KEY (id),
    CONSTRAINT fk_binhluan_phong     FOREIGN KEY (maPhong)         REFERENCES Phong (id),
    CONSTRAINT fk_binhluan_nguoidung FOREIGN KEY (maNguoiBinhLuan) REFERENCES NguoiDung (id)
);

-- Indexes for the most common searches
CREATE INDEX ix_phong_vitri        ON Phong (maViTri);
CREATE INDEX ix_datphong_phong     ON DatPhong (maPhong, ngayDen, ngayDi);
CREATE INDEX ix_datphong_nguoidung ON DatPhong (maNguoiDung);
CREATE INDEX ix_binhluan_phong     ON BinhLuan (maPhong);

-- ---------------------------------------------------------------------
-- Relationships
--   ViTri     1 ── n  Phong      (Phong.maViTri)
--   Phong     1 ── n  DatPhong   (DatPhong.maPhong)
--   NguoiDung 1 ── n  DatPhong   (DatPhong.maNguoiDung)
--   Phong     1 ── n  BinhLuan   (BinhLuan.maPhong)
--   NguoiDung 1 ── n  BinhLuan   (BinhLuan.maNguoiBinhLuan)
--
-- Business rules expected by the test cases but NOT enforced today
-- (checked in 03_CyberBnB_Queries.sql, section B):
--   R1  ngayDi > ngayDen (at least 1 night)                    BUG-003
--   R2  no two bookings of the same room overlap               BUG-001
--   R3  soLuongKhach between 1 and Phong.khach                 BOOK-C05
--   R4  saoBinhLuan between 1 and 5                            BUG-010
--   R5  email has a valid format (name@domain.tld)             BUG-006
--   R6  birthday is not in the future                          BUG-011
--   R7  phone = 10 digits starting with 0                      BUG-012
-- ---------------------------------------------------------------------
