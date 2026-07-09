-----------------------TABLES-----------------------

CREATE TABLE Medicine (
medicine_id INT PRIMARY KEY,
medicine_name VARCHAR(100),
medicine_type VARCHAR(50),
manufacturer VARCHAR(100),
price_per_unit DECIMAL(10,2)
);

CREATE TABLE Supplier (
supplier_id INT PRIMARY KEY,
supplier_name VARCHAR(100),
phone VARCHAR(15),
address VARCHAR(200)
);

CREATE TABLE Medicine_Batch (
batch_id INT PRIMARY KEY,
medicine_id INT,
supplier_id INT,
batch_number VARCHAR(50),
quantity INT,
manufacturing_date DATE,
expiry_date DATE,
storage_location VARCHAR(50),
arrival_date DATE,
FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id),
FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id)
);


-----------------------QUERIES-----------------------

___SELECT___

SELECT * FROM Medicine;

SELECT * FROM Medicine_Batch;

SELECT * FROM Supplier;


___BATCH AND MEDICINE INFO___

SELECT m.medicine_name, b.batch_number, b.quantity, b.expiry_date
FROM Medicine m
JOIN Medicine_Batch b ON m.medicine_id = b.medicine_id;

SELECT b.batch_number, s.supplier_name, b.quantity
FROM Medicine_Batch b
JOIN Supplier s ON b.supplier_id = s.supplier_id;


___EXPIRY MANAGEMENT___

SELECT batch_number, expiry_date
FROM Medicine_Batch
WHERE expiry_date BETWEEN CURRENT_DATE AND CURRENT_DATE + 30;

SELECT batch_number, expiry_date
FROM Medicine_Batch
WHERE expiry_date < CURRENT_DATE;


___STOCK CALCULATION___

SELECT medicine_id, SUM(quantity) AS total_stock
FROM Medicine_Batch
GROUP BY medicine_id;

SELECT m.medicine_name
FROM Medicine m
WHERE m.medicine_id NOT IN (
    SELECT medicine_id
    FROM Medicine_Batch
    WHERE quantity > 0
);

SELECT medicine_id, COUNT(*) AS batch_count
FROM Medicine_Batch
GROUP BY medicine_id
HAVING COUNT(*) > 1;


___FIFO/FEFO LOGIC___

SELECT *
FROM Medicine_Batch
WHERE medicine_id = 1
ORDER BY expiry_date ASC
LIMIT 1;

SELECT batch_number
FROM Medicine_Batch
WHERE quantity > 0
ORDER BY expiry_date ASC;


___MAINTAINANCE OPERATIONS___

DELETE FROM Medicine_Batch
WHERE expiry_date < CURRENT_DATE;

UPDATE Medicine_Batch
SET quantity = quantity - 5
WHERE batch_id = 101;


___REPORTING___

SELECT m.medicine_name, b.batch_number, b.quantity, b.expiry_date
FROM Medicine m
JOIN Medicine_Batch b ON m.medicine_id = b.medicine_id
ORDER BY m.medicine_name;
















