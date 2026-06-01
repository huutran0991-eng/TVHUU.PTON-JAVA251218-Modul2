CREATE DATABASE TSU_PTON_260202_TranVanHuu;
USE TSU_PTON_260202_TranVanHuu;
CREATE TABLE Passengers(
	passenger_id VARCHAR(5) PRIMARY KEY NOT NULL,
    passenger_full_name VARCHAR(100) NOT NULL,
    passenger_email VARCHAR(100) NOT NULL,
    passenger_phone VARCHAR(15) NOT NULL,
    passenger_cccd VARCHAR(20) NOT NULL
);
CREATE TABLE Trains(
	train_id VARCHAR(5) PRIMARY KEY NOT NULL,
    train_name VARCHAR(100) NOT NULL,
    train_type VARCHAR(10) NOT NULL,
    total_seats INT NOT NULL
);
DROP TABLE IF EXISTS Tickets;
CREATE TABLE Tickets(
	ticket_id VARCHAR(5) PRIMARY KEY NOT NULL,
    passenger_id VARCHAR(5) NOT NULL,
    train_id VARCHAR(5) NOT NULL ,
    departure_date DATE NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
	FOREIGN KEY(passenger_id) REFERENCES Passengers(passenger_id),
	FOREIGN KEY(train_id) REFERENCES Trains(train_id)
);


	-- Error Code: 3734. Failed to add the foreign key constraint. Missing column 'trains_id' for constraint 'tickets_ibfk_2' in the referenced table 'Trains'	0.0025 sec
CREATE TABLE  PaymentTransactions(
	transaction_id VARCHAR(5) PRIMARY KEY NOT NULL,
    ticket_id VARCHAR(5) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    transaction_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
   FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id) 
);

INSERT INTO Passengers(
	passenger_id ,
    passenger_full_name ,
    passenger_email ,
    passenger_phone ,
    passenger_cccd
    )
VALUES
	('P001', 'Nguyen Van An' , 'an.nguyen@example.com' , '0912345678' , '001234567890'),
    ('P002', 'Tran Thi Binh' , 'binh.tran@example.com' , '0923456789' , '002345678901'),
	('P003', 'Le Minh Chau' , 'chau.le@example.com' , '0934567890' , '003456789012'),
	('P004', 'Pham Quoc Dat' , 'dat.pham@example.com' , '0945678901' , '004567890123'),
    ('P005', 'Vo Thanh Em' , 'em.vom@example.com' , '0956789012' , '005678901234');

INSERT INTO Trains(
	train_id,
    train_name, 
    train_type,
    total_seats
)
VALUES
	('T0001', 'Tau Thong Nhat 1', 'SE', '500'),
    ('T0002', 'Tau Thong Nhat 2', 'TN', '450'),
    ('T0003', 'Tau Sai Gon - Hue', 'SE', '400'),
    ('T0004', 'Tau Ha Noi - Lao Cai', 'TN', '350'),
    ('T0005', 'Tau Da Nang Express', 'SE', '300');
INSERT INTO PaymentTransactions(
	transaction_id,
    ticket_id,
    payment_method,
    transaction_date,
    amount
)
VALUES
	('TR001', 'TK001', 'Credit Card', '2025-06-01', 850000),
    ('TR002', 'TK002', 'Cash','2025-06-02', 650000),
    ('TR003', 'TK003', 'Bank transfer', '2025-06-03', 720000),
    ('TR004', 'TK004', 'E-Wallet', '2025-06-04', 500000),
    ('TR005', 'TK005', 'Credit Card', '2025-06-05', 900000);
INSERT INTO Tickets(
	ticket_id,
    passenger_id ,
    train_id,
    departure_date,
    seat_number,
    ticket_price
)

VALUES
	('TK001', 'P001', 'T001', '2025-06-10', 'A01', '850000'),
    ('TK002', 'P002', 'T002', '2025-06-11', 'B05', '650000'),
    ('TK003', 'P003', 'T003', '2025-06-12', 'C10', '720000'),
    ('TK004', 'P004', 'T004', '2025-06-13', 'D12', '500000'),
    ('TK005', 'P005', 'T005', '2025-06-14', 'E08', '900000');

UPDATE Tickets T
SET T.ticket_price = ticket_price * 0.85
WHERE departure_date > '2025-05-01';

DELETE FROM PaymentTransactions
WHERE payment_method = 'E-Wallet' AND ticket_price < 200000;

SELECT 
	passenger_id ,
    passenger_full_name,
    passenger_email,
    passenger_phone FROM Passengers
ORDER BY passenger_full_name ASC;

SELECT 
	train_id,
    train_name,
    total_seats FROM Trains
    ORDER BY total_seats ASC;
-- 7----

-- 8--

-- 9--
SELECT 
    passenger_id,
    passenger_full_name,
    passenger_email,
    passenger_phone ,
    passenger_cccd FROM Passengers
    ORDER BY passenger_full_name ASC
    LIMIT 3 OFFSET 2;
-- 13 --
SELECT 
	passenger_full_name,
    passenger_email
    FROM Passengers
    WHERE passenger_full_name LIKE '%Hoàng%' AND passenger_email = '@gmail.com'
    ORDER BY passenger_full_name DESC;
-- 14--
SELECT * FROM Trains 
ORDER BY seats_number ASC
LIMIT 5 OFFSET 5;

CREATE VIEW vw_UpcomingTrips AS 
SELECT
	P.passenger_full_name,
	TR.train_id,
    TR.train_name,
    TR.seat_number,
    TR.ticket_price,
    T.departure_date FROM PaymentTransactions PT
	JOIN Passengers P ON P.passenger_id = PT.passenger_id
    JOIN Tickets T ON T.ticket_id = PT.ticket_id
	WHERE T.departure_date > '2025-06-01';
CREATE VIEW vw_HighValueTickets AS
SELECT 
	P.passenger_full_name,
    TR.traint_name,
    TR.seat_number,
    T.ticket_price
FROM Tickets T
JOIN Passengers P ON P.passenger_id = T.passenger_id
JOIN Trains TR ON TR.train_id = T.train_id
WHERE ticket_price > 500000
DELIMITER //
CREATE TRIGGER tg_check_ticket_date
AFTER INSERT ON Tickets
FOR EACH ROW
BEGIN
	IF departure_date < CURDATE() THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT  'Ngày khởi hành không hợp lệ'
   END IF;
END //
DELIMITER ;





    

    
    

    
    
    
    
		
    









