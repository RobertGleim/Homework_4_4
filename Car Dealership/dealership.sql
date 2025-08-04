-- CREATE TABLE DEALERSHIP (
--     ID INTEGER PRIMARY KEY AUTOINCREMENT,
--     NAME VARCHAR(100) NOT NULL
-- );

-- CREATE TABLE SALE_ASSOCIATE (
--     ID INTEGER PRIMARY KEY AUTOINCREMENT,
--     NAME VARCHAR(100) NOT NULL,
--     DEALERSHIP_ID INTEGER,
--     FOREIGN KEY (DEALERSHIP_ID) REFERENCES DEALERSHIP(ID)
-- );

-- CREATE TABLE CUSTOMERS (
--     ID INTEGER PRIMARY KEY AUTOINCREMENT,
--     NAME VARCHAR(100) NOT NULL,
--     EMAIL VARCHAR(100) NOT NULL UNIQUE,
--     PHONE VARCHAR(15) NOT NULL UNIQUE,
--     DEALERSHIP_ID INTEGER,
--     FOREIGN KEY (DEALERSHIP_ID) REFERENCES DEALERSHIP(ID)
-- );

-- CREATE TABLE MECHANIC (
--     ID INTEGER PRIMARY KEY AUTOINCREMENT,
--     NAME VARCHAR(100) NOT NULL,
--     DEALERSHIP_ID INTEGER,
--     FOREIGN KEY (DEALERSHIP_ID) REFERENCES DEALERSHIP(ID)
-- );

-- CREATE TABLE CARS (
--     ID INTEGER PRIMARY KEY AUTOINCREMENT,
--     MODEL VARCHAR(50) NOT NULL,
--     SALE_ASSOCIATE_ID INTEGER UNIQUE,
--     CUSTOMER_ID INTEGER,
--     DEALERSHIP_ID INTEGER,
--     FOREIGN KEY (SALE_ASSOCIATE_ID) REFERENCES SALE_ASSOCIATE(ID),
--     FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMERS(ID),
--     FOREIGN KEY (DEALERSHIP_ID) REFERENCES DEALERSHIP(ID)
-- );

-- CREATE TABLE SERVICES (
--     ID INTEGER PRIMARY KEY AUTOINCREMENT,
--     SERVICE_TYPE VARCHAR(300) NOT NULL,
--     COST DECIMAL(10, 2) NOT NULL,
--     CARS_ID INTEGER,
--     MECHANIC_ID INTEGER,
--     FOREIGN KEY (CARS_ID) REFERENCES CARS(ID),
--     FOREIGN KEY (MECHANIC_ID) REFERENCES MECHANIC(ID)
-- );

-- CREATE TABLE INVOICES (
--     ID INTEGER PRIMARY KEY AUTOINCREMENT,
--     CUSTOMER_ID INTEGER NOT NULL,
--     CARS_ID INTEGER NOT NULL,
--     SALE_ASSOCIATE_ID INTEGER NOT NULL,
--     SERVICES_ID INTEGER,
--     COST DECIMAL(10, 2) NOT NULL,
--     FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMERS(ID),
--     FOREIGN KEY (CARS_ID) REFERENCES CARS(ID),
--     FOREIGN KEY (SALE_ASSOCIATE_ID) REFERENCES SALE_ASSOCIATE(ID),
--     FOREIGN KEY (SERVICES_ID) REFERENCES SERVICES(ID)
-- );


-- ===========================================================================================================


INSERT INTO DEALERSHIP (NAME) VALUES
('Ford Dealership'),
('Chevy Dealership'),
('Dodge Dealership'),
('Kia Dealership'),
('Volvo Dealership');

INSERT INTO CARS (MODEL, SALE_ASSOCIATE_ID, CUSTOMER_ID, DEALERSHIP_ID) VALUES
('Mustang', 1, 1, 1),
('Ford F-150', 2, 2, 1),
('Ford Escape', 2, 4, 1),
('Ford Explorer', NULL, NULL, 1),
('Ford Fusion', NULL, NULL, 1),
('Chevy Camaro', 3, 3, 2),
('Chevy Silverado', 5, 5, 2),
('Chevy Equinox', NULL, NULL, 2),
('Chevy Tahoe', NULL, NULL, 2),
('Chevy Malibu', 3, 3, 2),
('Dodge Charger', 4, 4, 3),
('Dodge Durango', NULL, NULL, 3),
('Dodge Ram', 1, 1, 3),
('Dodge Caliber', NULL, NULL, 3),
('Dodge Caravan', 2, 5, 3),
('Kia Sorento', 5, 5, 4),
('Kia Sportage', NULL, NULL, 4),
('Kia Optima', NULL, NULL, 4),
('Kia Fort', NULL, NULL, 4),
('Kia Carnival', NULL, NULL, 4),
('Volvo S60', 4, 2, 5),
('Volvo XC90', 4, 2, 5),
('Volvo V60', NULL, NULL, 5),
('Volvo C30', NULL, NULL, 5),
('Volvo XC60', 4, 3, 5);

INSERT INTO CUSTOMERS (NAME, EMAIL, PHONE, DEALERSHIP_ID) VALUES
('John Doe','johndoe@gmail.com','222-222-2222', 1),
('Jane Smith','janesmith@gmail.com','333-333-3333', 2),
('Alice Johnson','aliceJohnson@gmail.com','444-444-4444', 3),
('Bob Brown','bobbrown@gmail.com','555-555-5555', 4),
('Charlie White','charliewhite@gmail.com','666-666-6666', 5),
('David Green','davidgreen@gmail.com','777-777-7777', 1),
('Eve Black','eveblack@gmail.com','888-888-8888', 2),
('Frank Blue','frankblue@gmail.com','999-999-9999', 3),
('Grace Yellow','gracyellow@gmail.com','111-111-1111', 4);


INSERT INTO SALE_ASSOCIATE (NAME, DEALERSHIP_ID) VALUES
('Mike Johnson', 1),
('Sarah Williams', 2),
('Tom Brown', 3),
('Emily Davis', 4),
('Chris Wilson', 5);

INSERT INTO SERVICES (SERVICE_TYPE, COST, CARS_ID, MECHANIC_ID) VALUES
('Oil Change', 29.99, 1, 1),
('Tire Rotation', 19.99, 2, 2),
('Brake Inspection', 49.99, 3, 3),
('Battery Replacement', 89.99, 4, 4),
('Transmission Service', 149.99, 5, 5);

INSERT INTO MECHANIC (NAME, DEALERSHIP_ID) VALUES
('Jake Smith', 3),
('Laura Johnson', 4),
('Kevin Brown', 1),
('Rachel Green', 1),
('Emily White', 2);

INSERT INTO INVOICES (CUSTOMER_ID, CARS_ID, SALE_ASSOCIATE_ID, SERVICES_ID, COST) VALUES
(1, 1, 1, 1, 29.99),
(2, 2, 1, 2, 19.99),
(3, 3, 2, 3, 49.99),
(4, 4, 3, 4, 89.99),
(5, 5, 4, 5, 149.99);

Drop Table MECHANIC;