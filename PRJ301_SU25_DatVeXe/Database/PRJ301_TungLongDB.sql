CREATE DATABASE PRJ301_TungLongDB
USE PRJ301_TungLongDB


-- Tạo bảng User
CREATE TABLE [User] (
    user_id VARCHAR(10) PRIMARY KEY,
    fullname NVARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100),
    role VARCHAR(20), -- admin, user, driver, attendant
    phone VARCHAR(20) UNIQUE
);
GO

-- Tạo bảng Employee (tài xế, tiếp viên)
CREATE TABLE Employee (
    emp_id VARCHAR(10) PRIMARY KEY, -- Chính là user_id
    emp_role VARCHAR(20) CHECK (emp_role IN ('driver', 'attendant')),
    status BIT DEFAULT 0, -- 0: sẵn sàng, 1: đang bận
    FOREIGN KEY (emp_id) REFERENCES [User](user_id)
);
GO

-- Tạo bảng Bus
CREATE TABLE Bus (
    bus_id VARCHAR(10) PRIMARY KEY,
    license_plate VARCHAR(15) NOT NULL,
    bus_name NVARCHAR(100) NOT NULL,
    bus_type NVARCHAR(50) NOT NULL,
    total_seats INT NOT NULL CHECK (total_seats > 0)
);
GO

-- Tạo bảng Route
CREATE TABLE Route (
    route_id VARCHAR(10) PRIMARY KEY,
    departure NVARCHAR(100),
    destination NVARCHAR(100),
    distance_km INT
);
GO

-- Tạo bảng Trip (chuyến xe)
CREATE TABLE Trip (
    trip_id VARCHAR(10) PRIMARY KEY,
    bus_id VARCHAR(10) FOREIGN KEY REFERENCES Bus(bus_id),
    route_id VARCHAR(10) FOREIGN KEY REFERENCES Route(route_id),
    departure_time DATETIME,
    arrival_time DATETIME,
    driver_id VARCHAR(10) FOREIGN KEY REFERENCES Employee(emp_id),
    attendant_id VARCHAR(10) FOREIGN KEY REFERENCES Employee(emp_id)
);
GO

-- Tạo bảng Ticket
CREATE TABLE Ticket (
    ticket_id VARCHAR(10) PRIMARY KEY,
    trip_id VARCHAR(10) FOREIGN KEY REFERENCES Trip(trip_id),
    user_id VARCHAR(10) FOREIGN KEY REFERENCES [User](user_id),
    seat_number INT,
    booking_time DATETIME,
    price DECIMAL(10, 0),
    status VARCHAR(20) -- booked, paid, canceled
);
GO

CREATE TABLE Seat (
    seat_number VARCHAR(5) PRIMARY KEY,      -- A1, A2, B3 
    trip_id VARCHAR(10) NOT NULL,
    is_available BIT DEFAULT 1,          -- 1: trống, 0: đã đặt
    ticket_id VARCHAR(10) NULL,

    CONSTRAINT FK_Seat_Trip FOREIGN KEY (trip_id) REFERENCES Trip(trip_id),
    CONSTRAINT FK_Seat_Ticket FOREIGN KEY (ticket_id) REFERENCES Ticket(ticket_id)
);

