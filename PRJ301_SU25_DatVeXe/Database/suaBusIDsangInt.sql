SELECT name 
FROM sys.foreign_keys 
WHERE parent_object_id = OBJECT_ID('Bus');

ALTER TABLE Trip
DROP CONSTRAINT FK__Trip__bus_id__412EB0B6; -- hoặc tên chính xác của constraint nếu khác


-- Thêm cột mới
ALTER TABLE Bus ADD new_bus_id INT IDENTITY(1,1);

-- Cập nhật bảng Trip: ánh xạ old bus_id sang new_bus_id
-- Bước này cần bảng tạm để ánh xạ
SELECT old.bus_id, new.new_bus_id
INTO Bus_Map
FROM Bus old
JOIN Bus new ON old.license_plate = new.license_plate;

-- Cập nhật Trip
UPDATE Trip
SET bus_id = bm.new_bus_id
FROM Trip t
JOIN Bus_Map bm ON t.bus_id = bm.bus_id;

-- Xóa FK cũ (nếu chưa xóa)
ALTER TABLE Bus DROP CONSTRAINT PK__Bus__6ACEF8ED35BB95D9; -- hoặc đổi theo tên bạn tìm được


-- Xóa cột cũ và đổi tên cột mới
ALTER TABLE Bus DROP COLUMN bus_id;
EXEC sp_rename 'Bus.new_bus_id', 'bus_id', 'COLUMN';


-- Đặt lại khóa chính
ALTER TABLE Bus
ADD CONSTRAINT PK_Bus PRIMARY KEY (bus_id);

ALTER TABLE Trip
ADD CONSTRAINT FK_Trip_Bus FOREIGN KEY (bus_id)
REFERENCES Bus(bus_id);

SELECT COLUMN_NAME, DATA_TYPE 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Trip' AND COLUMN_NAME = 'bus_id';

ALTER TABLE Trip
ALTER COLUMN bus_id INT;

-- 1. Xóa khóa ngoại từ Trip nếu có
ALTER TABLE Trip DROP CONSTRAINT FK_Trip_Bus;

-- 2. Xóa bảng Bus cũ
DROP TABLE Bus;

-- 3. Tạo lại bảng Bus mới với bus_id là INT IDENTITY và nằm đầu tiên
CREATE TABLE Bus (
    bus_id INT IDENTITY(1,1) PRIMARY KEY,
    license_plate VARCHAR(50),
    bus_name VARCHAR(100),
    bus_type VARCHAR(50),
    total_seats INT
);

-- 4. Tạo lại khóa ngoại từ Trip → Bus
ALTER TABLE Trip
ADD CONSTRAINT FK_Trip_Bus FOREIGN KEY (bus_id)
REFERENCES Bus(bus_id);


ALTER TABLE Bus
ALTER COLUMN bus_type NVARCHAR(50);

ALTER TABLE Bus
ALTER COLUMN bus_type NVARCHAR(50);

-- 30/06/2025 --

SELECT 
    f.name AS ForeignKeyName,
    OBJECT_NAME(f.parent_object_id) AS TableName
FROM 
    sys.foreign_keys f
WHERE 
    OBJECT_NAME(f.parent_object_id) = 'Trip';


	DECLARE @sql NVARCHAR(MAX) = '';

SELECT @sql += 'ALTER TABLE [' + OBJECT_NAME(parent_object_id) + '] DROP CONSTRAINT [' + name + '];' + CHAR(13)
FROM sys.foreign_keys
WHERE OBJECT_NAME(parent_object_id) = 'Trip';

PRINT @sql;
EXEC sp_executesql @sql;


-- Kiểm tra tất cả các foreign key liên quan đến bảng TRIP
SELECT * 
FROM sys.foreign_keys 
WHERE parent_object_id = OBJECT_ID('Trip')
   OR referenced_object_id = OBJECT_ID('Trip');
DECLARE @sql NVARCHAR(MAX) = '';

SELECT @sql += 'ALTER TABLE [' + OBJECT_NAME(parent_object_id) + '] DROP CONSTRAINT [' + name + '];' + CHAR(13)
FROM sys.foreign_keys
WHERE referenced_object_id = OBJECT_ID('Trip'); -- Tất cả FK tham chiếu đến Trip

PRINT @sql;  -- In ra kiểm tra cho chắc
EXEC sp_executesql @sql;

ALTER TABLE [Ticket] DROP CONSTRAINT [FK__Ticket__trip_id__3E52440B];
ALTER TABLE [Seat] DROP CONSTRAINT [FK_Seat_Trip];



DROP TABLE Trip;

CREATE TABLE Trip (
    trip_id INT IDENTITY(1,1) PRIMARY KEY,
    bus_id INT,
    route_id INT,
    departure_time DATETIME,
    arrival_time DATETIME,
    driver_id INT,
    attendant_id INT
);

-- Kiểm tra kiểu dữ liệu cột driver_id và attendant_id trong Trip
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Trip' AND COLUMN_NAME IN ('driver_id', 'attendant_id');

-- Kiểm tra kiểu dữ liệu cột emp_id trong Employee
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Employee' AND COLUMN_NAME = 'emp_id';

DROP TABLE Employee;

CREATE TABLE Employee (
    emp_id INT IDENTITY(1,1) PRIMARY KEY,
    emp_role NVARCHAR(50),
    status NVARCHAR(50)
);

-- Liên kết Trip với Bus
ALTER TABLE Trip 
ADD CONSTRAINT FK_Trip_Bus FOREIGN KEY (bus_id) REFERENCES Bus(bus_id);

-- Liên kết Trip với Route
ALTER TABLE Trip 
ADD CONSTRAINT FK_Trip_Route FOREIGN KEY (route_id) REFERENCES Route(route_id);

-- Liên kết Trip với Employee (driver)
ALTER TABLE Trip 
ADD CONSTRAINT FK_Trip_Driver FOREIGN KEY (driver_id) REFERENCES Employee(emp_id);

-- Liên kết Trip với Employee (attendant)
ALTER TABLE Trip 
ADD CONSTRAINT FK_Trip_Attendant FOREIGN KEY (attendant_id) REFERENCES Employee(emp_id);

SELECT name 
FROM sys.foreign_keys 
WHERE parent_object_id = OBJECT_ID('Route');

-- Dùng dynamic SQL để xóa hết FK trên bảng Route
DECLARE @sql NVARCHAR(MAX) = '';

SELECT @sql += 'ALTER TABLE Route DROP CONSTRAINT [' + name + '];' + CHAR(13)
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('Route');

PRINT @sql;  -- kiểm tra câu lệnh trước
EXEC sp_executesql @sql;

ALTER TABLE Route 
ALTER COLUMN departure NVARCHAR(100);

ALTER TABLE Route 
ALTER COLUMN destination NVARCHAR(100);

-- Tạo khóa ngoại
ALTER TABLE Route 
ADD CONSTRAINT FK_Route_Departure 
FOREIGN KEY (departure) REFERENCES Location(name);

ALTER TABLE Route 
ADD CONSTRAINT FK_Route_Destination 
FOREIGN KEY (destination) REFERENCES Location(name);


