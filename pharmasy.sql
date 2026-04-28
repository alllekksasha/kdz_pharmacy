USE PharmacyDB;
GO

-- Поставщики
CREATE TABLE sellers (
    seller_id INT IDENTITY(1,1) PRIMARY KEY,
    seller_name NVARCHAR(255) NOT NULL UNIQUE,
    email_address NVARCHAR(255) NOT NULL UNIQUE,
    phone NVARCHAR(20),
    inn NVARCHAR(12),
    bank_account NVARCHAR(30),
    rating DECIMAL(3,2) DEFAULT 0,
    created_date DATETIME DEFAULT GETDATE(),
    is_active BIT DEFAULT 1
);

-- Производители
CREATE TABLE manufactures (
    manufacture_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(255) NOT NULL,
    country NVARCHAR(100) NOT NULL,
    city NVARCHAR(100),
    address NVARCHAR(MAX),
    phone NVARCHAR(20),
    website NVARCHAR(255),
    license_number NVARCHAR(50),
    is_active BIT DEFAULT 1,
    composition_id INT
);

-- Составы лекарств
CREATE TABLE medicine_compositions (
    composition_id INT IDENTITY(1,1) PRIMARY KEY,
    medicine_id INT NOT NULL,
    main_component NVARCHAR(255) NOT NULL,
    concentration NVARCHAR(50),
    form NVARCHAR(100),
    dosage_instruction NVARCHAR(MAX),
    country NVARCHAR(100)
);

-- Лекарства
CREATE TABLE medicines (
    medicine_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(255) NOT NULL,
    count_in_package INT DEFAULT 1,
    unit NVARCHAR(20),
    type NVARCHAR(50),
    country NVARCHAR(100),
    price DECIMAL(10,2) NOT NULL,
    seller_id INT,
    expiration_date DATE NOT NULL,
    analog_id INT,
    prescription_required BIT DEFAULT 0,
    min_stock_level INT DEFAULT 10,
    registration_number NVARCHAR(50),
    manufacturer_name NVARCHAR(255),
    created_date DATETIME DEFAULT GETDATE()
);

-- Аптеки
CREATE TABLE pharmacies (
    pharmacy_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(255) NOT NULL,
    address NVARCHAR(MAX) NOT NULL,
    phone NVARCHAR(20),
    manager_name NVARCHAR(255),
    license_number NVARCHAR(50),
    working_hours NVARCHAR(100)
);

-- Остатки на складах
CREATE TABLE stocks (
    stock_id INT IDENTITY(1,1) PRIMARY KEY,
    medicine_id INT NOT NULL,
    pharmacy_id INT NOT NULL,
    current_count INT NOT NULL DEFAULT 0,
    reserved_count INT DEFAULT 0,
    last_updated DATETIME DEFAULT GETDATE(),
    min_reorder_level INT DEFAULT 10,
    CONSTRAINT UQ_stocks UNIQUE (medicine_id, pharmacy_id)
);

-- Пользователи
CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(100) NOT NULL UNIQUE,
    full_name NVARCHAR(255),
    phone NVARCHAR(20),
    email NVARCHAR(255),
    role NVARCHAR(50) DEFAULT 'customer',
    created_date DATETIME DEFAULT GETDATE()
);

-- Заказы
CREATE TABLE orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    order_date DATETIME DEFAULT GETDATE(),
    status NVARCHAR(50) DEFAULT 'new', -- возможные статусы new, confirmed, shipped, delivered, cancelled
    seller_id INT,
    user_id INT,
    pharmacy_id INT,
    total_amount DECIMAL(12,2) DEFAULT 0,
    delivery_address NVARCHAR(MAX),
    expected_delivery_date DATE,
    notes NVARCHAR(MAX)
);

-- Позиции заказов
CREATE TABLE order_items (
    item_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT NOT NULL,
    medicine_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    total_price DECIMAL(10,2),
    batch_number NVARCHAR(50)
);

INSERT sellers (seller_name, email_address, phone, inn, rating) VALUES
(N'ФармПоставка', N'farm@mail.ru', N'+7(495)123-45-67', N'1234567890', 4.5),
(N'МедСервис', N'medservice@yandex.ru', N'+7(812)987-65-43', N'0987654321', 4.2),
(N'Здоровье+', N'zdorovye@gmail.com', N'+7(495)111-22-33', N'1112223334', 4.8),
(N'АптекаПоставка', N'apteka@supply.ru', N'+7(495)444-55-66', N'4445556667', 4.0),
(N'ФармЛогистика', N'logistika@pharm.ru', N'+7(812)777-88-99', N'7778889990', 4.7),
(N'МедТорг', N'medtorg@mail.ru', N'+7(495)222-33-44', N'2223334445', 3.9),
(N'ЗдравСнаб', N'zdrav@sn.ru', N'+7(495)555-66-77', N'5556667778', 4.3),
(N'ФармХолдинг', N'holding@pharm.ru', N'+7(812)333-44-55', N'3334445556', 4.6);

INSERT pharmacies (name, address, phone, manager_name) VALUES
(N'Аптека №1', N'Москва, ул. Ленина 1', N'+7(495)100-01-02', N'Иванов И.И.'),
(N'Здоровье', N'СПб, Невский пр. 10', N'+7(812)200-02-03', N'Петров П.П.'),
(N'Аптека №2', N'Москва, ул. Пушкина 5', N'+7(495)300-03-04', N'Сидоров С.С.'),
(N'Витамин', N'СПб, Московский пр. 20', N'+7(812)400-04-05', N'Козлов К.К.'),
(N'Аптека №3', N'Москва, Тверская 15', N'+7(495)500-05-06', N'Морозов М.М.'),
(N'Здоровье Плюс', N'Екатеринбург, ул. Ленина 25', N'+7(343)600-06-07', N'Васильев В.В.'),
(N'ФармМаркет', N'Новосибирск, Красный пр. 30', N'+7(383)700-07-08', N'Дмитриев Д.Д.'),
(N'Аптечный Куток', N'Казань, Баумана 40', N'+7(843)800-08-09', N'Егоров Е.Е.');

INSERT users (username, full_name, phone, role) VALUES
(N'admin', N'Администратор Системы', N'+7(495)000-00-01', N'admin'),
(N'user1', N'Иванов Иван Иванович', N'+7(495)111-11-22', N'customer'),
(N'user2', N'Петров Петр Петрович', N'+7(495)222-22-33', N'customer'),
(N'manager1', N'Сидорова Мария Сергеевна', N'+7(495)333-33-44', N'manager'),
(N'user3', N'Козлов Константин Константинович', N'+7(495)444-44-55', N'customer'),
(N'pharmacist1', N'Васильев Владимир Владимирович', N'+7(495)666-66-77', N'pharmacist'),
(N'user4', N'Дмитриева Дарья Дмитриевна', N'+7(495)777-77-88', N'customer'),
(N'manager2', N'Алексеев Алексей Алексеевич', N'+7(812)111-11-11', N'manager');

INSERT medicines (name, count_in_package, unit, type, country, price, seller_id, expiration_date, prescription_required) VALUES
(N'Аспирин', 10, N'табл', N'Обезболивающее', N'Россия', 50.00, 1, '2026-06-01', 0),
(N'Парацетамол', 10, N'табл', N'Жаропонижающее', N'Индия', 80.00, 1, '2026-03-15', 0),
(N'Ибупрофен', 20, N'табл', N'Противовоспалительное', N'Германия', 120.00, 2, '2026-08-20', 0),
(N'Витамин C', 30, N'табл', N'Витамины', N'Россия', 150.00, 3, '2027-01-10', 0),
(N'Аскорутин', 50, N'табл', N'Витамины', N'Беларусь', 90.00, 3, '2026-05-30', 0),
(N'Зиртек', 10, N'табл', N'Антигистаминное', N'Индия', 250.00, 4, '2026-07-15', 0),
(N'Аугментин', 14, N'табл', N'Антибиотик', N'Индия', 450.00, 5, '2026-04-20', 1),
(N'Омепразол', 14, N'капс', N'Язвеннное', N'Индия', 180.00, 6, '2026-02-28', 1),
(N'Ацетилсалициловая кислота', 10, N'табл', N'Обезболивающее', N'Польша', 45.00, 2, '2026-12-01', 0);

INSERT stocks (medicine_id, pharmacy_id, current_count, reserved_count, min_reorder_level) VALUES
(1, 1, 45, 5, 10),
(2, 1, 8, 2, 10),      
(3, 2, 18, 0, 15),
(4, 2, 67, 3, 20),
(5, 3, 34, 1, 10),
(6, 3, 12, 4, 10),     
(7, 4, 8, 2, 5),       
(8, 4, 22, 1, 10),
(9, 1, 30, 0, 10);
--INSERT stocks (medicine_id, pharmacy_id, current_count, reserved_count, min_reorder_level) 
--VALUES (1, 1, 45, 5, 10);
--delete stocks where stock_id = 10
SET DATEFORMAT ymd;
SET LANGUAGE us_english;
GO
INSERT orders (order_date, status, seller_id, user_id, pharmacy_id, total_amount, expected_delivery_date) VALUES
('2025-11-25', 'delivered', 1, 2, 1, 1250.00, '2025-11-28'),
('2025-11-26', 'shipped', 2, 3, 2, 890.00, '2025-11-30'),
('2025-11-27', 'confirmed', 3, 4, 1, 1450.00, '2025-12-02'),
('2025-11-28', 'new', 4, 5, 3, 780.00, '2025-12-03'),
('2025-11-29', 'delivered', 5, 6, 2, 2100.00, '2025-12-01'),
('2025-11-30', 'cancelled', 6, 7, 4, 340.00, '2025-12-04'),
('2025-12-01', 'shipped', 1, 8, 5, 980.00, '2025-12-05'),
('2025-12-02', 'confirmed', 7, 2, 1, 1670.00, '2025-12-07');

INSERT order_items (order_id, medicine_id, quantity, unit_price, total_price) VALUES
(1, 1, 10, 50.00, 500.00),
(1, 2, 5, 80.00, 400.00),
(2, 3, 4, 120.00, 480.00),
(3, 4, 3, 150.00, 450.00),
(4, 5, 6, 90.00, 540.00),
(5, 7, 2, 450.00, 900.00),
(6, 8, 1, 180.00, 180.00),
(7, 1, 8, 50.00, 400.00);

INSERT medicine_compositions (medicine_id, main_component, concentration, form, country) VALUES
(1, N'Ацетилсалициловая кислота', N'500 мг', N'таблетки', N'Россия'),
(2, N'Парацетамол', N'500 мг', N'таблетки', N'Индия'),
(3, N'Ибупрофен', N'400 мг', N'таблетки', N'Германия'),
(4, N'Аскорбиновая кислота', N'500 мг', N'таблетки', N'Россия'),
(5, N'Рутин', N'20 мг', N'таблетки', N'Беларусь'),
(6, N'Цетиризин', N'10 мг', N'таблетки', N'Индия'),
(7, N'Амоксициллин', N'500 мг', N'таблетки', N'Индия'),
(8, N'Омепразол', N'20 мг', N'капсулы', N'Индия'),
(9, N'Ацетилсалициловая кислота', N'500 мг', N'таблетки', N'Польша');

INSERT manufactures (name, country, city, composition_id) VALUES
(N'Фармстандарт', N'Россия', N'Москва', 1),
(N'ИндийФарм', N'Индия', N'Хайдарабад', 2),
(N'Bayer', N'Германия', N'Леверкузен', 3),
(N'Витаминный Комбинат', N'Россия', N'Уфа', 4),
(N'Беларуфарм', N'Беларусь', N'Минск', 5),
(N'Юник Фарма', N'Индия', N'Мумбаи', 6),
(N'Сандоз', N'Индия', N'Гуджарат', 7),
(N'Dr. Reddy', N'Индия', N'Хайдарабад', 8),
(N'Polpharma', N'Польша', N'Лодзь', 9); 
--select* from sellers
--select * from manufactures
--select * from medicine_compositions
--select * from medicines
--select * from order_items
--select * from orders
--select * from pharmacies
--select * from sellers
--select * from stocks
--select * from users

-- 3. Внешние ключи

ALTER TABLE medicines 
ADD CONSTRAINT FK_medicines_sellers FOREIGN KEY (seller_id) REFERENCES sellers(seller_id);

ALTER TABLE medicine_compositions 
ADD CONSTRAINT FK_compositions_medicines FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id);

ALTER TABLE manufactures 
ADD CONSTRAINT FK_manufactures_compositions FOREIGN KEY (composition_id) REFERENCES medicine_compositions(composition_id);

ALTER TABLE stocks 
ADD CONSTRAINT FK_stocks_medicines FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id);

ALTER TABLE stocks 
ADD CONSTRAINT FK_stocks_pharmacies FOREIGN KEY (pharmacy_id) REFERENCES pharmacies(pharmacy_id);

ALTER TABLE orders 
ADD CONSTRAINT FK_orders_sellers FOREIGN KEY (seller_id) REFERENCES sellers(seller_id);

ALTER TABLE orders 
ADD CONSTRAINT FK_orders_users FOREIGN KEY (user_id) REFERENCES users(user_id);

ALTER TABLE orders 
ADD CONSTRAINT FK_orders_pharmacies FOREIGN KEY (pharmacy_id) REFERENCES pharmacies(pharmacy_id);

ALTER TABLE order_items 
ADD CONSTRAINT FK_order_items_orders FOREIGN KEY (order_id) REFERENCES orders(order_id);

ALTER TABLE order_items 
ADD CONSTRAINT FK_order_items_medicines FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id);


go
-- Информация о лекарствах в продаже
CREATE VIEW vw_MedicinesForSale AS
SELECT 
    m.medicine_id, m.name, m.type, s.current_count, m.unit, m.price,
    m.country as medicine_country, mc.country as producer_country,
    m.seller_id , se.seller_name, m.expiration_date
FROM medicines m
JOIN stocks s ON m.medicine_id = s.medicine_id
JOIN sellers se ON m.seller_id = se.seller_id
JOIN medicine_compositions mc ON m.medicine_id = mc.medicine_id;
go
--select * from vw_MedicinesForSale
--select * from pharmacies
--select * from medicines
go
-- Аналоги по составу
CREATE VIEW vw_MedicineAnalogs AS
SELECT DISTINCT
    m1.medicine_id AS original_id,
    m1.name AS original_name,
    m2.medicine_id AS analog_id,
    m2.name AS analog_name
FROM medicines m1
JOIN medicine_compositions mc1 ON m1.medicine_id = mc1.medicine_id
JOIN medicine_compositions mc2 ON mc1.main_component = mc2.main_component
JOIN medicines m2 ON m2.medicine_id = mc2.medicine_id
WHERE 
m1.medicine_id <> m2.medicine_id
--select * from vw_MedicineAnalogs
GO

--DROP VIEW vw_MedicineAnalogs
GO


-- Остатки < 10 упаковок
CREATE VIEW vw_LowStockAlerts AS
SELECT 
    m.name, s.pharmacy_id, p.name as pharmacy_name,
    s.current_count, m.min_stock_level
FROM stocks s
JOIN medicines m ON s.medicine_id = m.medicine_id
JOIN pharmacies p ON s.pharmacy_id = p.pharmacy_id
WHERE s.current_count < 10;

select * from vw_LowStockAlerts
GO
--ФУНКЦИИ
-- 1. Расчет общей стоимости остатков
CREATE FUNCTION fn_TotalStockValue(@pharmacy_id INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @total DECIMAL(12,2);
    SELECT @total = SUM(st.current_count * m.price)
    FROM stocks st JOIN medicines m ON st.medicine_id = m.medicine_id
    WHERE st.pharmacy_id = @pharmacy_id;
    RETURN ISNULL(@total, 0);
END;
GO
--тест fn_TotalStockValue
SELECT dbo.fn_TotalStockValue(1) AS pharmacy1_total;
SELECT dbo.fn_TotalStockValue(999) AS non_existent;   
GO
-- 2. Проверка просрочки лекарств
CREATE FUNCTION fn_ExpiredMedicines(@pharmacy_id INT)
RETURNS INT
AS
BEGIN
    DECLARE @count INT;
    SELECT @count = COUNT(*)
    FROM stocks st JOIN medicines m ON st.medicine_id = m.medicine_id
    WHERE st.pharmacy_id = @pharmacy_id 
    AND m.expiration_date < GETDATE();
    RETURN @count;
END;
GO
--тест fn_ExpiredMedicines
UPDATE medicines SET expiration_date = '2025-01-01' WHERE medicine_id = 1;
SELECT dbo.fn_ExpiredMedicines(1) AS expired_test;  --  1
UPDATE medicines SET expiration_date = '2026-06-01' WHERE medicine_id = 1;
GO
 
-- 3. Среднее время выполнения заказов поставщиком (в днях)
CREATE FUNCTION fn_SellerAvgDeliveryTime(@seller_id INT)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @avg_days DECIMAL(5,2);
    
    SELECT @avg_days = AVG(DATEDIFF(day, o.order_date, o.expected_delivery_date))
    FROM orders o 
    WHERE o.seller_id = @seller_id 
    AND o.status IN ('delivered', 'shipped')
    AND o.expected_delivery_date IS NOT NULL;
    RETURN ISNULL(@avg_days, 0);
END;
GO
--тест fn_SellerAvgDeliveryTime
SELECT dbo.fn_SellerAvgDeliveryTime(1) AS seller1_avg;

GO
-- 1. Автоматическое формирование заказов (остатки <10)
CREATE PROCEDURE sp_CreateLowStockOrders
AS
BEGIN
    INSERT INTO orders (status, pharmacy_id)
    SELECT 'new', st.pharmacy_id
    FROM vw_LowStockAlerts st
    --WHERE NOT EXISTS (SELECT 1 FROM orders as o 
    --                 WHERE o.pharmacy_id = st.pharmacy_id 
    --                 AND o.status = 'new');
END;
DROP PROCEDURE sp_CreateLowStockOrders
GO
--тест sp_CreateLowStockOrders
--DELETE oi
--FROM order_items oi
--JOIN orders o ON oi.order_id = o.order_id
--WHERE o.status = 'new'
--  AND EXISTS (
--      SELECT 1 FROM vw_LowStockAlerts st 
--      WHERE st.pharmacy_id = o.pharmacy_id
--  );
--DELETE o
--FROM orders o
--WHERE EXISTS (
--        SELECT 1
--        FROM vw_LowStockAlerts st
--        WHERE st.pharmacy_id = o.pharmacy_id
--);
UPDATE stocks 
SET current_count = 3,  
    last_updated = GETDATE()
WHERE medicine_id = 1 AND pharmacy_id = 1;
SELECT * FROM stocks where pharmacy_id = 1;
EXEC sp_CreateLowStockOrders;  -- Создает заказы для аптек с низкими остатками
SELECT * FROM orders WHERE status = 'new' ORDER BY order_id DESC;
SELECT * FROM vw_LowStockAlerts

GO
--2.Поиск аналога
CREATE PROCEDURE sp_FindAnalogs @medicine_name NVARCHAR(255)
AS
BEGIN
    SELECT 
        m.analog_name, 
        a.price, 
        a.country AS analog_country
    FROM vw_MedicineAnalogs m
    JOIN medicines a ON m.analog_id = a.medicine_id
    WHERE m.original_name = @medicine_name;
END;
GO

--тест sp_FindAnalogs
EXEC sp_FindAnalogs @medicine_name = N'Аспирин'; 
GO
-- 3.проверка аптеки
CREATE PROCEDURE sp_PharmacyHealthCheck @pharmacy_id INT
AS
BEGIN
    SELECT 
        p.name AS pharmacy_name,
        dbo.fn_TotalStockValue(@pharmacy_id) AS total_stock_value,
        dbo.fn_ExpiredMedicines(@pharmacy_id) AS expired_count,
        CASE 
            WHEN dbo.fn_ExpiredMedicines(@pharmacy_id) > 0 THEN 'Проблемы с просрочкой'
            WHEN dbo.fn_TotalStockValue(@pharmacy_id) < 50000 THEN 'Низкая стоимость запасов'
            ELSE 'OK'
        END AS status
    FROM pharmacies p 
    WHERE p.pharmacy_id = @pharmacy_id;
END;
GO
EXEC sp_PharmacyHealthCheck @pharmacy_id = 1;


GO
--1.Обновление остатков(уменьшение при заказе)
CREATE TRIGGER tr_OrderItem_Insert
ON order_items
AFTER INSERT
AS
BEGIN
    UPDATE stocks 
    SET current_count = current_count - i.quantity,
        last_updated = GETDATE()
    FROM inserted i
    JOIN medicines m ON i.medicine_id = m.medicine_id
    JOIN stocks st ON m.medicine_id = st.medicine_id 
    AND st.pharmacy_id = (SELECT pharmacy_id FROM orders o WHERE o.order_id = i.order_id);
END;
GO
SELECT * FROM stocks
--ТЕСТ tr_OrderItem_Insert
DECLARE @test_order2 INT;
INSERT orders (status, pharmacy_id, user_id) VALUES ('confirmed', 1, 1);
SET @test_order2 = SCOPE_IDENTITY();
INSERT order_items (order_id, medicine_id, quantity, unit_price, total_price) 
VALUES (@test_order2, 1, 3, 50.00, 100.00);
SELECT current_count FROM stocks WHERE medicine_id = 1 AND pharmacy_id = 1;
GO
-- 2.блокировка проблемных поставщиков
CREATE TRIGGER tr_Orders_BeforeInsert
ON orders
FOR INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM inserted i 
        JOIN sellers s ON i.seller_id = s.seller_id
        WHERE dbo.fn_SellerAvgDeliveryTime(s.seller_id) > 10  -- медленные поставщики
    )
    BEGIN
        RAISERROR('Поставщик имеет среднее время доставки более 10 дней', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO
SELECT * FROM orders
SELECT * FROM sellers
--ТЕСТ  tr_Orders_BeforeInsert
INSERT sellers (seller_name, email_address) VALUES (N'Медленный1', N'slow@tes0t.ru');
DECLARE @slow_seller INT = SCOPE_IDENTITY();
-- Создадим заказы с задержками
INSERT orders (status, seller_id, pharmacy_id) VALUES ('delivered', @slow_seller, 1);
UPDATE orders SET expected_delivery_date = DATEADD(day, 20, order_date) WHERE seller_id = @slow_seller;
INSERT orders (status, seller_id, pharmacy_id) VALUES ('new', 1, 1);
GO
--3.пересчет total_amount при добавлении в заказ лекарства
CREATE TRIGGER tr_OrderItem_After
ON order_items
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    UPDATE o SET total_amount = (
        SELECT SUM(quantity * unit_price) 
        FROM order_items oi 
        WHERE oi.order_id = o.order_id
    )
    FROM orders o
    WHERE o.order_id IN (
        SELECT order_id FROM inserted
        UNION
        SELECT order_id FROM deleted
    );
END;
GO
SELECT * FROM orders
--ТЕСТ tr_OrderItem_After
DECLARE @test_order3 INT;
INSERT orders (status, pharmacy_id, total_amount) 
VALUES ('new', 1, 0);
SET @test_order3 = SCOPE_IDENTITY(); 
INSERT order_items (order_id, medicine_id, quantity, unit_price, total_price) 
VALUES (@test_order3, 2, 3, 80.00, 240.00),
(@test_order3, 1, 2, 50.00, 100.00) ;
delete order_items where order_id=@test_order3 and medicine_id = 2
SELECT total_amount FROM orders WHERE order_id = @test_order3;
GO


CREATE VIEW vw_StockManagement AS
SELECT st.stock_id, m.name, st.current_count, st.reserved_count, p.name AS pharmacy
FROM stocks st
JOIN medicines m ON st.medicine_id = m.medicine_id
JOIN pharmacies p ON st.pharmacy_id = p.pharmacy_id;
go


--  Реализовать возможность изменения, добавления и удаления записей, 
--как минимум, в одно представление (view).
CREATE TRIGGER vw_StockManagement_InsteadOf
ON vw_StockManagement
INSTEAD OF INSERT, UPDATE, DELETE
AS
BEGIN
    IF EXISTS(SELECT * FROM inserted) AND EXISTS(SELECT * FROM deleted)
    BEGIN
        -- UPDATE
        UPDATE stocks 
        SET current_count = i.current_count, reserved_count = i.reserved_count
        FROM inserted i
        WHERE stocks.stock_id = i.stock_id;
    END
    IF EXISTS(SELECT * FROM deleted) AND NOT EXISTS(SELECT * FROM inserted)
    BEGIN
        -- DELETE
        DELETE stocks FROM deleted d WHERE stocks.stock_id = d.stock_id;
    END
    IF EXISTS(SELECT 1 FROM INSERTED) AND NOT EXISTS(SELECT 1 FROM DELETED)
    BEGIN
    --INSERT
    INSERT stocks (medicine_id, pharmacy_id, current_count, reserved_count)
    SELECT m.medicine_id, p.pharmacy_id, i.current_count, i.reserved_count
    FROM INSERTED i
    JOIN medicines m ON i.name = m.name
    JOIN pharmacies p ON i.pharmacy = p.name
    WHERE NOT EXISTS (
            SELECT 1 FROM stocks s 
            WHERE s.medicine_id = m.medicine_id 
            AND s.pharmacy_id = p.pharmacy_id)
    END
END;
GO
DROP TRIGGER vw_StockManagement_InsteadOf;
GO

--тест vw_StockManagement_InsteadOf
--тест UPDATE 
UPDATE vw_StockManagement 
SET current_count = 100, reserved_count = 5 
WHERE stock_id = 1;
SELECT current_count, reserved_count FROM vw_StockManagement WHERE stock_id = 1;
--тест INSERT
INSERT vw_StockManagement (name, current_count, reserved_count, pharmacy) -- не добавляется, тк аспирин уже есть в 1 аптеке 
VALUES (N'Аспирин', 999, 0, N'Аптека №1');
SELECT * FROM vw_StockManagement WHERE name = N'Аспирин';

INSERT vw_StockManagement (name, current_count, reserved_count, pharmacy) -- добавляется 
VALUES (N'Парацетамол', 15, 2, N'Аптека №2');
SELECT * FROM vw_StockManagement WHERE name = N'Парацетамол';
--тест DELETE
DELETE FROM vw_StockManagement WHERE stock_id = 1;
SELECT * FROM vw_StockManagement WHERE stock_id = 1;
SELECT * FROM stocks WHERE stock_id = 1;






--SELECT * FROM vw_StockManagement WHERE stock_id = 1;
--select * from stocks
--select * from pharmacies
--select * from medicines

--SET IDENTITY_INSERT stocks ON;
--INSERT stocks (stock_id, medicine_id, pharmacy_id, current_count, reserved_count, min_reorder_level) 
--VALUES (1, 1, 1, 45, 5, 10);  -- Аспирин в Аптеку №1
--SET IDENTITY_INSERT stocks OFF;

