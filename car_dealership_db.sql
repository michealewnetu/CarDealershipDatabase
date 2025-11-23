DROP DATABASE IF EXISTS car_dealership;

CREATE DATABASE car_dealership;

USE car_dealership;

CREATE TABLE dealerships (
    dealership_id INT AUTO_INCREMENT,
    name VARCHAR(50),
    address VARCHAR(50),
    phone VARCHAR(12),
    PRIMARY KEY (dealership_id)
);

CREATE TABLE vehicles (
    VIN VARCHAR(17) NOT NULL,
    year INT,
    make VARCHAR(30),
    model VARCHAR(30),
    vehicle_type VARCHAR(20),
    color VARCHAR(20),
    odometer INT,
    price DECIMAL(10,2),
    SOLD BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (VIN)
);

CREATE TABLE inventory (
    dealership_id INT,
    VIN VARCHAR(17),
    PRIMARY KEY (dealership_id, VIN),
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

CREATE TABLE sales_contracts (
    id INT AUTO_INCREMENT,
    VIN VARCHAR(17),
    sale_date DATE,
    customer_name VARCHAR(50),
    customer_email VARCHAR(50),
    sales_tax DECIMAL(10,2),
    recording_fee DECIMAL(10,2),
    processing_fee DECIMAL(10,2),
    total_price DECIMAL(10,2),
    is_financed BOOLEAN,
    PRIMARY KEY (id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

CREATE TABLE lease_contracts (
    id INT AUTO_INCREMENT,
    VIN VARCHAR(17),
    lease_start DATE,
    lease_end DATE,
    customer_name VARCHAR(50),
    customer_email VARCHAR(50),
    expected_ending_value DECIMAL(10,2),
    lease_fee DECIMAL(10,2),
    monthly_payment DECIMAL(10,2),
    PRIMARY KEY (id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

INSERT INTO dealerships (name, address, phone) VALUES
('Premier Auto Sales', '123 Main St Dallas TX', '214-555-0101'),
('Quality Motors', '456 Oak Ave Fort Worth TX', '817-555-0202'),
('Luxury Car Center', '789 Elm Blvd Plano TX', '972-555-0303'),
('Budget Auto Depot', '321 Pine Rd Irving TX', '469-555-0404');

INSERT INTO vehicles (VIN, year, make, model, vehicle_type, color, odometer, price, SOLD) VALUES
('1HGBH41JXMN109186', 2021, 'Honda', 'Civic', 'Sedan', 'Blue', 15000, 22500.00, FALSE),
('2FMDK3GC4DBA12345', 2020, 'Ford', 'Explorer', 'SUV', 'Black', 32000, 28900.00, FALSE),
('5YJSA1E14HF123456', 2022, 'Tesla', 'Model S', 'Sedan', 'White', 8000, 67500.00, FALSE),
('3FA6P0HD9DR234567', 2019, 'Ford', 'Mustang', 'Coupe', 'Red', 24000, 31200.00, FALSE),
('WBAPL5C50AA345678', 2023, 'BMW', '3 Series', 'Sedan', 'Silver', 5000, 42000.00, FALSE),
('1G1BE5SM3H7456789', 2018, 'Chevrolet', 'Camaro', 'Coupe', 'Yellow', 41000, 26500.00, FALSE),
('JM1BL1SF8A1567890', 2021, 'Mazda', 'Mazda3', 'Sedan', 'Gray', 18000, 21800.00, FALSE),
('1C4RJFAG6FC678901', 2020, 'Jeep', 'Grand Cherokee', 'SUV', 'Green', 28000, 34200.00, FALSE),
('5TFUY5F18MX789012', 2022, 'Toyota', 'Tundra', 'Truck', 'Black', 12000, 48900.00, FALSE),
('1FTFW1E59MFA90123', 2021, 'Ford', 'F-150', 'Truck', 'Blue', 22000, 39500.00, TRUE),
('WVWAA7AU6DW001234', 2019, 'Volkswagen', 'Passat', 'Sedan', 'White', 35000, 19200.00, FALSE),
('3GCPYFED5LG012345', 2023, 'Chevrolet', 'Silverado', 'Truck', 'Red', 7500, 51200.00, FALSE),
('1HGCV1F16JA123456', 2018, 'Honda', 'Accord', 'Sedan', 'Silver', 48000, 18900.00, FALSE),
('2C3CCAGG8FH234567', 2020, 'Dodge', 'Challenger', 'Coupe', 'Orange', 19000, 33700.00, FALSE),
('5NPD84LF4KH345678', 2022, 'Hyundai', 'Sonata', 'Sedan', 'Blue', 11000, 24600.00, FALSE);

INSERT INTO inventory (dealership_id, VIN) VALUES
(1, '1HGBH41JXMN109186'),
(1, '2FMDK3GC4DBA12345'),
(1, '5YJSA1E14HF123456'),
(1, '3FA6P0HD9DR234567'),
(2, 'WBAPL5C50AA345678'),
(2, '1G1BE5SM3H7456789'),
(2, 'JM1BL1SF8A1567890'),
(2, '1C4RJFAG6FC678901'),
(3, '5TFUY5F18MX789012'),
(3, '1FTFW1E59MFA90123'),
(3, 'WVWAA7AU6DW001234'),
(4, '3GCPYFED5LG012345'),
(4, '1HGCV1F16JA123456'),
(4, '2C3CCAGG8FH234567'),
(4, '5NPD84LF4KH345678');

INSERT INTO sales_contracts (VIN, sale_date, customer_name, customer_email, sales_tax, recording_fee, processing_fee, total_price, is_financed) VALUES
('1FTFW1E59MFA90123', '2024-09-15', 'John Smith', 'jsmith@email.com', 3160.00, 100.00, 295.00, 42555.00, TRUE),
('5YJSA1E14HF123456', '2024-10-03', 'Sarah Johnson', 'sjohnson@email.com', 5400.00, 100.00, 495.00, 73495.00, FALSE),
('3FA6P0HD9DR234567', '2024-08-22', 'Mike Davis', 'mdavis@email.com', 2496.00, 100.00, 295.00, 34091.00, TRUE);

INSERT INTO lease_contracts (VIN, lease_start, lease_end, customer_name, customer_email, expected_ending_value, lease_fee, monthly_payment) VALUES
('WBAPL5C50AA345678', '2024-09-01', '2027-09-01', 'Emily Rodriguez', 'erodriguez@email.com', 21000.00, 2940.00, 599.00),
('1C4RJFAG6FC678901', '2024-10-15', '2027-10-15', 'David Martinez', 'dmartinez@email.com', 17100.00, 2394.00, 479.00);