-- PHẦN 1: TẠO CSDL & BẢNG
CREATE DATABASE LiveStreamDB;
USE LiveStreamDB;

CREATE TABLE Creator (
  creator_id VARCHAR(10) PRIMARY KEY,
  creator_name NVARCHAR(50),
  creator_email VARCHAR(50) UNIQUE,
  creator_phone VARCHAR(15),
  creator_platform NVARCHAR(30)
);

CREATE TABLE Studio (
  studio_id VARCHAR(10) PRIMARY KEY,
  studio_name NVARCHAR(50),
  studio_location NVARCHAR(50),
  hourly_price DECIMAL(10,2),
  studio_status NVARCHAR(20)
);

CREATE TABLE LiveSession (
  session_id INT PRIMARY KEY,
  creator_id VARCHAR(10),
  studio_id VARCHAR(10),
  session_date DATE,
  duration_hours INT,
  FOREIGN KEY (creator_id) REFERENCES Creator(creator_id),
  FOREIGN KEY (studio_id) REFERENCES Studio(studio_id)
);

CREATE TABLE Payment (
  payment_id INT PRIMARY KEY,
  session_id INT,
  payment_method NVARCHAR(20),
  payment_amount DECIMAL(10,2),
  payment_date DATE,
  FOREIGN KEY (session_id) REFERENCES LiveSession(session_id)
);

-- PHẦN 1: CHÈN DỮ LIỆU
INSERT INTO Creator VALUES
('CR01','NguyenVanA','a@live.com','0901111111','Tiktok'),
('CR02','TranThiB','b@live.com','0902222222','Youtube'),
('CR03','LeMinhC','c@live.com','0903333333','Facebook'),
('CR04','PhamThiD','d@live.com','0904444444','Tiktok'),
('CR05','VuHoangE','e@live.com','0905555555','Shopeelive');

INSERT INTO Studio VALUES
('ST01','StudioA','HaNoi',20,'Available'),
('ST02','StudioB','HCM',25,'Available'),
('ST03','StudioC','Danang',30,'Booked'),
('ST04','StudioD','HaNoi',22,'Available'),
('ST05','StudioE','CanTho',18,'Maintenance');

INSERT INTO LiveSession VALUES
(1,'CR01','ST01','2025-05-01',3),
(2,'CR02','ST02','2025-05-02',4),
(3,'CR03','ST03','2025-05-03',2),
(4,'CR01','ST04','2025-05-04',5),
(5,'CR05','ST02','2025-05-05',1);

INSERT INTO Payment VALUES
(1,1,'Cash',60,'2025-05-01'),
(2,2,'CreditCard',100,'2025-05-02'),
(3,3,'BankTransfer',60,'2025-05-03'),
(4,4,'CreditCard',110,'2025-05-04'),
(5,5,'Cash',25,'2025-05-05');

-- PHẦN 1: UPDATE / DELETE
UPDATE Creator SET creator_platform='YouTube' WHERE creator_id='CR03';
UPDATE Studio SET studio_status='Available', hourly_price=hourly_price*0.9 WHERE studio_id='ST05';
DELETE FROM Payment WHERE payment_method='Cash' AND payment_date<'2025-05-03';

-- PHẦN 2: TRUY VẤN CƠ BẢN
SELECT * FROM Studio WHERE studio_status='Available' AND hourly_price>20;
SELECT creator_name,creator_phone FROM Creator WHERE creator_platform='Tiktok';
SELECT studio_id,studio_name,hourly_price FROM Studio ORDER BY hourly_price DESC;
SELECT * FROM Payment WHERE payment_method='CreditCard' ORDER BY payment_id LIMIT 3;
SELECT creator_id,creator_name FROM Creator ORDER BY creator_id LIMIT 2 OFFSET 2;

-- PHẦN 3: TRUY VẤN NÂNG CAO
SELECT L.session_id,C.creator_name,S.studio_name,L.duration_hours,P.payment_amount
FROM LiveSession L JOIN Creator C ON L.creator_id=C.creator_id
JOIN Studio S ON L.studio_id=S.studio_id JOIN Payment P ON L.session_id=P.session_id;

SELECT S.studio_id