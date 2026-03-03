DROP TABLE IF EXISTS crime_scene_reports;
CREATE TABLE crime_scene_reports (
    id INT IDENTITY(1,1) PRIMARY KEY,
    date DATE,
    time TIME,
    location VARCHAR(100),
    description VARCHAR(MAX)
);

DROP TABLE IF EXISTS traffic_cameras;
CREATE TABLE traffic_cameras (
    id INT IDENTITY(1,1) PRIMARY KEY,
    timestamp DATETIME,
    location VARCHAR(100),
    license_plate VARCHAR(20),
    car_make VARCHAR(50),
    car_color VARCHAR(20)
);

DROP TABLE IF EXISTS vehicle_owners;
CREATE TABLE vehicle_owners (
    license_plate VARCHAR(20) PRIMARY KEY,
    owner_name VARCHAR(100),
    national_id VARCHAR(14),
    phone_number VARCHAR(20)
);

DROP TABLE IF EXISTS sobia_king_sales;
CREATE TABLE sobia_king_sales (
    transaction_id INT IDENTITY(1,1) PRIMARY KEY,
    timestamp DATETIME,
    order_details VARCHAR(MAX),
    total_price DECIMAL(8,2),
    customer_phone VARCHAR(20)
);

DROP TABLE IF EXISTS phone_calls;
CREATE TABLE phone_calls (
    id INT IDENTITY(1,1) PRIMARY KEY,
    caller_number VARCHAR(20),
    receiver_number VARCHAR(20),
    duration_seconds INT,
    timestamp DATETIME
);

DROP TABLE IF EXISTS ramses_station_tickets;
CREATE TABLE ramses_station_tickets (
    id INT IDENTITY(1,1) PRIMARY KEY,
    national_id VARCHAR(14),
    passenger_name VARCHAR(100),
    destination VARCHAR(50),
    departure_time DATETIME,
    train_number VARCHAR(10),
    seat_number VARCHAR(10)
);