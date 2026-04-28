CREATE DATABASE Bus_tickets;
USE Bus_tickets;
-- bảng passengers
CREATE TABLE Passengers(
	passenger_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(15) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    card_type VARCHAR(50) NOT NULL,
    balace DECIMAL(10,2) NOT NULL,
    join_date DATE NOT NULL
    
);

-- bảng routes
CREATE TABLE Routes (
    route_id VARCHAR(5) PRIMARY KEY NOT NULL,
    route_name VARCHAR(100) NOT NULL,
    start_point VARCHAR(100) NOT NULL,
    end_point VARCHAR(100) NOT NULL,
    distance DECIMAL(5,2) NOT NULL,
    base_fare DECIMAL(10,2) NOT NULL
);


CREATE TABLE Buses (
    bus_id VARCHAR(5) PRIMARY KEY NOT NULL,
    plate_number VARCHAR(15) NOT NULL UNIQUE,
    route_id VARCHAR(5) NOT NULL,
    capacity INT NOT NULL,
    battery_level INT NOT NULL,
    FOREIGN KEY (route_id) REFERENCES Routes(route_id)
);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    passenger_id VARCHAR(5) NOT NULL,
    bus_id VARCHAR(5) NOT NULL,
    tap_time DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Success',
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    FOREIGN KEY (bus_id) REFERENCES Buses(bus_id),
    UNIQUE (passenger_id, bus_id)
);

-- Passengers
INSERT INTO Passengers
 VALUES ('P01','Nguyễn Văn Hùng','0911222333','Student',50000,'2025-01-01'),
		('P02','Lê Thị Mai','0988777666','Elder',100000,'2025-02-10'),
		('P03','Trần Hoàng Long','0905444333','Normal',20000,'2025-03-05'),
		('P04','Phạm Thu Thảo','0977111222','Student',30000,'2025-04-15');


-- Routes
INSERT INTO Routes 
VALUES ('R01','Tuyến E01','Bến xe Mỹ Đình','Công viên Thống Nhất',15.5,7000),
	   ('R02','Tuyến E02','Hào Nam','Khu đô thị Ocean Park',22.0,9000),
	   ('R03','Tuyến E03','Sân bay Nội Bài','Cầu Giấy',30.0,15000);


-- Buses
INSERT INTO Buses 
VALUES ('B01','29E-001.01','R01',45,85),
	   ('B02','29E-002.15','R02',50,40),
	   ('B03','29E-003.09','R01',45,15);


-- Tickets
INSERT INTO Tickets(ticket_id, passenger_id, bus_id, tap_time, status) 
VALUES (1,'P01','B01','2025-11-10 07:15:00','Success'),
	   (2,'P02','B02','2025-11-10 08:30:00','Success'),
	   (3,'P03','B01','2025-11-11 17:45:00','Failed'),
	   (4,'P01','B03','2025-11-12 06:00:00','Success');

UPDATE Routes
SET base_fare = base_fare * 1.1
WHERE route_id = 'R02';


UPDATE Passengers
SET card_type = 'Premium'
WHERE passenger_id = 'P03';


DELETE FROM Tickets
WHERE status = 'Failed';


ALTER TABLE Buses
ADD CONSTRAINT chk_battery CHECK (battery_level BETWEEN 0 AND 100);

ALTER TABLE Passengers
ADD gender VARCHAR(10);

SELECT * FROM Routes
WHERE distance > 20;

SELECT full_name, phone
FROM Passengers
WHERE card_type = 'Student';

SELECT bus_id, plate_number, battery_level
FROM Buses
ORDER BY battery_level DESC;

SELECT * FROM Tickets
ORDER BY tap_time DESC
LIMIT 3;

SELECT route_name, base_fare
FROM Routes
LIMIT 2 OFFSET 1;

UPDATE Routes
SET base_fare = base_fare * 0.5
WHERE start_point = 'Hào Nam';

UPDATE Routes
SET start_point = UPPER(start_point),
    end_point = UPPER(end_point);

DELETE FROM Tickets
WHERE bus_id IN (SELECT bus_id FROM Buses WHERE battery_level = 0);

DELETE FROM Buses
WHERE battery_level = 0;

SELECT t.ticket_id, p.full_name, b.plate_number, r.route_name
FROM Tickets t
JOIN Passengers p ON t.passenger_id = p.passenger_id
JOIN Buses b ON t.bus_id = b.bus_id
JOIN Routes r ON b.route_id = r.route_id
WHERE t.status = 'Success';

SELECT r.route_name, COUNT(b.bus_id) AS total_bus
FROM Routes r
LEFT JOIN Buses b ON r.route_id = b.route_id
GROUP BY r.route_name;

SELECT p.full_name, SUM(r.base_fare) AS total_spent
FROM Tickets t
JOIN Passengers p ON t.passenger_id = p.passenger_id
JOIN Buses b ON t.bus_id = b.bus_id
JOIN Routes r ON b.route_id = r.route_id
WHERE t.status = 'Success'
GROUP BY p.full_name;

SELECT p.full_name, COUNT(t.ticket_id) AS total_trip
FROM Tickets t
JOIN Passengers p ON t.passenger_id = p.passenger_id
GROUP BY p.full_name
HAVING COUNT(t.ticket_id) >= 2;

SELECT *
FROM Routes
WHERE base_fare > (SELECT AVG(base_fare) FROM Routes);

SELECT DISTINCT p.full_name
FROM Tickets t
JOIN Passengers p ON t.passenger_id = p.passenger_id
JOIN Buses b ON t.bus_id = b.bus_id
WHERE b.plate_number = '29E-001.01';

SELECT b.bus_id, r.route_name
FROM Buses b
JOIN Routes r ON b.route_id = r.route_id
WHERE b.battery_level < 20;
