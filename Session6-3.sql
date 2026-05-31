CREATE DATABASE Customer_Point;
CREATE SCHEMA CP;
CREATE TABLE CP.Customer (
                          id      SERIAL        PRIMARY KEY,
                          name    VARCHAR(100),
                          email   VARCHAR(100),
                          phone   VARCHAR(20),
                          points  INT
);


--- 1. Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO CP.Customer (name, email, phone, points)
VALUES  ('Vũ Thị Hoa',       'hoa.vu@gmail.com',      '0901234567', 430),
        ('Đặng Văn Hùng',    'hung.dang@gmail.com',   '0923456789', 175),
        ('Bùi Thị Mai',      'mai.bui@yahoo.com',     '0945678901', 290),
        ('Nguyễn Văn Dũng',  'dung.nv@gmail.com',     '0956789012', 610),
        ('Trần Minh Khoa',   'khoa.tran@gmail.com',   '0967890123', 55),
        ('Lê Thị Thu',       'thu.le@outlook.com',    '0978901234', 380),
        ('Phạm Quang Vinh',  NUll,                    '0989012345', 120);

--- 2. Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
SELECT DISTINCT name FROM CP.Customer;

--- 3. Tìm các khách hàng chưa có email (IS NULL)
SELECT c.id,
       c.name,
       c.email,
       c.phone,
       c.points
FROM CP.Customer c
WHERE c.email IS NULL;


--- 4. Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
SELECT c.id,
       c.name,
       c.email,
       c.phone,
       c.points
FROM CP.Customer c
ORDER BY c.points DESC
LIMIT 3 OFFSET 1;

--- 5. Sắp xếp danh sách khách hàng theo tên giảm dần
SELECT c.id,
       c.name,
       c.email,
       c.phone,
       c.points
FROM CP.Customer c
ORDER BY c.name DESC