--Текущие клиенты и их активные программы
CREATE OR ALTER VIEW vActiveClientPrograms AS
SELECT 
    c.client_id,
    c.lastname + ' ' + c.firstname + ' ' + c.middlename AS client_name,
    p.name AS program_name,
    cp.start_date,
    cp.end_date
FROM clients AS c
JOIN client_program AS cp 
ON c.client_id = cp.client_id
JOIN programs AS p 
ON cp.program_id = p.program_id
WHERE cp.end_date >= GETDATE() OR cp.end_date IS NULL;
GO

--Недельное расписание всех групп с инструкторами
CREATE OR ALTER VIEW vWeeklySchedule AS
SELECT 
    g.group_id,
    p.name AS program_name,
    i.lastname + ' ' + i.firstname + ' ' + i.middlename AS instructor_name,
    gs.weekday,
    gs.start_time,
    gs.end_time
FROM groups AS g
JOIN programs AS p 
ON g.program_id = p.program_id
JOIN instructors AS i 
ON g.instructor_id = i.instructor_id
JOIN group_schedule AS gs 
ON g.group_id = gs.group_id;
GO

--Просроченные платежи
CREATE OR ALTER VIEW vOverduePayments AS
SELECT 
    py.payment_id,
    py.client_id,
    py.amount,
    py.line_total,
    py.payment_date AS due_date,
    DATEDIFF(DAY, py.payment_date, GETDATE()) AS days_overdue,
    py.paid,
    CASE 
        WHEN DATEDIFF(DAY, py.payment_date, GETDATE()) <= 7 THEN 'Небольшая просрочка'
        WHEN DATEDIFF(DAY, py.payment_date, GETDATE()) <= 30 THEN 'Средняя просрочка'
        ELSE 'Сильная просрочка'
    END AS overdue_severity
FROM payments AS py
WHERE py.paid = 0
  AND py.payment_date < GETDATE();
GO


--Демонстрация vActiveClientPrograms
SELECT * FROM vActiveClientPrograms

SELECT * FROM client_program

--Демонстрация vWeeklySchedule
SELECT * FROM vWeeklySchedule

--Демонстрация vOverduePayments
BEGIN TRANSACTION;

SELECT * FROM vOverduePayments

DELETE FROM vOverduePayments
WHERE overdue_severity = 'Сильная просрочка'

SELECT * FROM vOverduePayments

SELECT * FROM payments

UPDATE vOverduePayments
SET amount = amount + 1
WHERE client_id = 1;

SELECT * FROM vOverduePayments

ROLLBACK TRANSACTION;

DROP VIEW IF EXISTS vActiveClientPrograms