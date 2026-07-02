SET IDENTITY_INSERT programs ON;

INSERT INTO programs (program_id, name, description) VALUES
(1, 'Плавание для начинающих', 'Базовый курс обучения плаванию'),
(2, 'Профессиональное плавание', 'Подготовка спортсменов для соревнований'),
(3, 'Аквааэробика', 'Фитнес-программа в воде'),
(4, 'Детское плавание', 'Обучение детей от 5 лет'),
(5, 'Синхронное плавание', 'Художественное плавание в группе'),
(6, 'Индивидуальное занятие', 'Индивидуальное занятие с тренером');

SET IDENTITY_INSERT programs OFF;

SET IDENTITY_INSERT clients ON;

INSERT INTO clients (client_id, firstname, middlename, lastname, phone, email, registration_date) VALUES
(1, 'Иван', 'Петрович', 'Смирнов', '+79161234567', 'ivan.smirnov@example.com', '2024-01-15'),
(2, 'Мария', 'Ивановна', 'Кузнецова', '+79162345678', 'maria.kuznetsova@example.com', '2024-01-20'),
(3, 'Алексей', 'Сергеевич', 'Попов', '+79163456789', 'alexey.popov@example.com', '2024-02-05'),
(4, 'Елена', 'Дмитриевна', 'Васильева', '+79164567890', 'elena.vasilyeva@example.com', '2024-02-10'),
(5, 'Дмитрий', 'Андреевич', 'Петров', '+79165678901', 'dmitry.petrov@example.com', '2024-03-01'),
(6, 'Ольга', 'Викторовна', 'Соколова', '+79166789012', 'olga.sokolova@example.com', '2024-03-15'),
(7, 'Сергей', 'Николаевич', 'Михайлов', '+79167890123', 'sergey.mikhailov@example.com', '2024-03-20'),
(8, 'Анна', 'Павловна', 'Фролова', '+79168901234', 'anna.frolova@example.com', '2024-04-01'),
(9, 'Павел', 'Владимирович', 'Никитин', '+79169012345', 'pavel.nikitin@example.com', '2024-04-10'),
(10, 'Татьяна', 'Олеговна', 'Орлова', '+79160123456', 'tatyana.orlova@example.com', '2024-04-15');

UPDATE clients SET age = 35 WHERE client_id = 1;  
UPDATE clients SET age = 28 WHERE client_id = 2;  
UPDATE clients SET age = 42 WHERE client_id = 3; 
UPDATE clients SET age = 10 WHERE client_id = 4;   
UPDATE clients SET age = 50 WHERE client_id = 5;   
UPDATE clients SET age = 33 WHERE client_id = 6;  
UPDATE clients SET age = 19 WHERE client_id = 7;  
UPDATE clients SET age = 45 WHERE client_id = 8;   
UPDATE clients SET age = 25 WHERE client_id = 9;  
UPDATE clients SET age = 8  WHERE client_id = 10; 

SET IDENTITY_INSERT clients OFF;

DELETE FROM client_program;

INSERT INTO client_program (client_id, program_id, start_date, end_date) VALUES
(1, 1, '2025-01-20', '2026-06-20'),
(1, 3, '2025-02-01', '2026-07-01'),
(2, 2, '2025-01-25', '2026-12-25'),
(2, 5, '2025-03-01', '2026-09-01'),
(3, 1, '2025-02-10', '2026-07-10'),
(4, 4, '2025-02-15', '2026-08-15'),
(5, 2, '2025-03-05', '2026-12-05'),
(6, 3, '2024-03-20', '2024-09-20'),
(7, 1, '2024-03-25', '2024-08-25'),
(8, 5, '2024-04-05', '2024-10-05'),
(9, 4, '2024-04-15', '2024-10-15'),
(10, 2, '2024-04-20', '2024-12-20');

INSERT INTO program_levels (program_id, level_id, level_name, age_category, difficulty) VALUES
(1, 1, 'Начальный', 'взрослые', 2),
(1, 2, 'Средний', 'взрослые', 4),
(1, 3, 'Продвинутый', 'взрослые', 6),
(2, 1, 'Базовый', 'взрослые', 5),
(2, 2, 'Профессиональный', 'взрослые', 8),
(2, 3, 'Мастер', 'взрослые', 10),
(3, 1, 'Легкий', 'взрослые', 3),
(3, 2, 'Средний', 'взрослые', 5),
(4, 1, 'Детский начальный', 'дети', 1),
(4, 2, 'Детский средний', 'дети', 3),
(4, 3, 'Детский продвинутый', 'дети', 5),
(5, 1, 'Начальный', 'взрослые', 4),
(5, 2, 'Средний', 'взрослые', 6),
(5, 3, 'Продвинутый', 'взрослые', 8);

SET IDENTITY_INSERT instructors ON;

DELETE FROM instructors;

INSERT INTO instructors (instructor_id, firstname, middlename, lastname, phone, email, registration_date) VALUES
(1, 'Андрей', 'Владимирович', 'Иванов', '+79161111111', 'andrey.ivanov@example.com', '2023-12-01'),
(2, 'Наталья', 'Сергеевна', 'Семенова', '+79162222222', 'natalia.semenova@example.com', '2023-12-05'),
(3, 'Виктор', 'Петрович', 'Козлов', '+79163333333', 'victor.kozlov@example.com', '2023-12-10'),
(4, 'Екатерина', 'Александровна', 'Новикова', '+79164444444', 'ekaterina.novikova@example.com', '2023-12-15'),
(5, 'Михаил', 'Дмитриевич', 'Морозов', '+79165555555', 'mikhail.morozov@example.com', '2024-01-01');

SET IDENTITY_INSERT instructors OFF;

DELETE FROM instructor_programs;

INSERT INTO instructor_programs (instructor_id, program_id, role, start_date, end_date) VALUES
(1, 1, 'Главный тренер', '2024-01-01', '2026-12-31'),
(1, 2, 'Тренер', '2024-01-01', '2026-12-31'),
(2, 3, 'Инструктор', '2024-01-01', '2026-12-31'),
(2, 4, 'Детский тренер', '2024-01-01', '2026-12-31'),
(3, 2, 'Старший тренер', '2024-01-01', '2026-12-31'),
(3, 5, 'Хореограф', '2024-01-01', '2026-12-31'),
(4, 1, 'Ассистент', '2024-02-01', '2026-11-30'),
(4, 4, 'Детский тренер', '2024-01-01', '2026-12-31'),
(5, 3, 'Инструктор', '2024-01-01', '2026-12-31'),
(5, 5, 'Тренер', '2024-01-01', '2026-12-31');

SET IDENTITY_INSERT groups ON;

DELETE FROM groups

INSERT INTO groups (group_id, program_id, instructor_id, start_date, end_date) VALUES
(1, 1, 1, '2025-01-15', '2026-06-15'),  
(2, 1, 4, '2025-02-01', '2026-07-01'), 
(3, 2, 3, '2025-01-20', '2026-12-20'),  
(4, 3, 2, '2024-02-01', '2024-08-01'), 
(5, 4, 2, '2024-01-10', '2024-07-10'), 
(6, 4, 4, '2024-02-15', '2024-08-15'),  
(7, 5, 3, '2024-03-01', '2024-09-01'),  
(8, 5, 5, '2024-03-15', '2024-09-15'); 

SET IDENTITY_INSERT groups OFF;

SET IDENTITY_INSERT group_schedule ON;

INSERT INTO group_schedule (schedule_id, group_id, weekday, start_time, end_time) VALUES
(1, 1, 1, '18:00', '19:30'), 
(2, 1, 3, '18:00', '19:30'), 
(3, 2, 2, '19:00', '20:30'), 
(4, 2, 4, '19:00', '20:30'), 
(5, 3, 1, '19:00', '21:00'), 
(6, 3, 3, '19:00', '21:00'), 
(7, 3, 5, '19:00', '21:00'),
(8, 4, 2, '10:00', '11:30'), 
(9, 4, 4, '10:00', '11:30'), 
(10, 5, 3, '16:00', '17:00'), 
(11, 5, 5, '16:00', '17:00'), 
(12, 6, 1, '17:00', '18:00'), 
(13, 6, 4, '17:00', '18:00'),
(14, 7, 2, '20:00', '21:30'), 
(15, 7, 5, '20:00', '21:30'), 
(16, 8, 3, '19:30', '21:00'); 

SET IDENTITY_INSERT group_schedule OFF;

SET IDENTITY_INSERT pricing ON;

INSERT INTO pricing (price_id, program_id, base_price, discount_percent) VALUES
(1, 1, 5000.00, 0),
(2, 1, 4500.00, 10),
(3, 2, 8000.00, 0),
(4, 2, 7200.00, 10),
(5, 3, 4000.00, 0),
(6, 3, 3600.00, 10),
(7, 4, 3500.00, 0),
(8, 4, 3150.00, 10),
(9, 5, 6000.00, 0),
(10, 5, 5400.00, 10),
(11, 6, 5000.00, 0);

SET IDENTITY_INSERT pricing OFF;

SET IDENTITY_INSERT payments ON;

DELETE FROM payments; 

INSERT INTO payments (payment_id, price_id, client_id, amount, line_total, payment_date, paid) VALUES
(1, 1, 1, 5000.00, (SELECT line_total FROM pricing WHERE price_id = 1), '2025-01-18', 1),
(2, 3, 2, 8000.00, (SELECT line_total FROM pricing WHERE price_id = 3), '2025-01-22', 1),
(3, 1, 3, 5000.00, (SELECT line_total FROM pricing WHERE price_id = 1), '2025-02-10', 1),
(4, 5, 1, 4000.00, (SELECT line_total FROM pricing WHERE price_id = 5), '2025-11-30', 0),
(5, 7, 4, 3500.00, (SELECT line_total FROM pricing WHERE price_id = 7), '2025-02-12', 1),
(6, 4, 2, 7200.00, (SELECT line_total FROM pricing WHERE price_id = 4), '2025-03-03', 1),
(7, 9, 2, 6000.00, (SELECT line_total FROM pricing WHERE price_id = 9), '2025-03-18', 1),
(8, 1, 1, 5000.00, (SELECT line_total FROM pricing WHERE price_id = 1), '2025-03-22', 1),
(9, 9, 5, 6000.00, (SELECT line_total FROM pricing WHERE price_id = 9), '2025-04-03', 1),
(10, 7, 4, 3500.00, (SELECT line_total FROM pricing WHERE price_id = 7), '2025-04-10', 1),
(11, 5, 6, 4000.00, (SELECT line_total FROM pricing WHERE price_id = 5), '2024-03-18', 1),
(12, 2, 1, 4500.00, (SELECT line_total FROM pricing WHERE price_id = 2), '2024-04-20', 1),
(13, 9, 8, 6000.00, (SELECT line_total FROM pricing WHERE price_id = 9), '2024-04-03', 1),
(14, 7, 9, 3500.00, (SELECT line_total FROM pricing WHERE price_id = 7), '2024-04-10', 1),
(15, 3, 10, 8000.00, (SELECT line_total FROM pricing WHERE price_id = 3), '2024-04-18', 0);

SET IDENTITY_INSERT payments OFF;

