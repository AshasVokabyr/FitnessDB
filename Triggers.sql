--Триггер для автоматического удаления клиентов с сильной просрочкой
CREATE OR ALTER TRIGGER trg_DeleteSeverelyOverdueClients
ON payments
AFTER UPDATE, INSERT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @client_id INT;
    
    SELECT @client_id = client_id 
    FROM vOverduePayments 
    WHERE overdue_severity = 'Сильная просрочка';
    
    IF @client_id IS NOT NULL
    BEGIN
        DELETE FROM clients 
        WHERE client_id = @client_id;
    END
END;
GO


--Триггер для проверки корректности дат в client_program
CREATE OR ALTER TRIGGER trg_CheckClientProgramDates
ON client_program
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;
    
    IF EXISTS (
        SELECT 1 FROM inserted 
        WHERE start_date > end_date OR start_date >= GETDATE()
    )
    BEGIN
        RAISERROR('Некорректные даты программы', 16, 1);
        RETURN;
    END
    
    INSERT INTO client_program (client_id, program_id, start_date, end_date)
    SELECT client_id, program_id, start_date, end_date FROM inserted;
END;
GO


--Триггер для автоматического назначения пробной программы новому клиенту
CREATE OR ALTER TRIGGER trg_AutoAssignTrialProgram
ON clients
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @new_client_id INT;
    DECLARE @trial_program_id INT;
    
    SET @trial_program_id = 1;
    
    DECLARE client_cursor CURSOR FOR
        SELECT client_id FROM inserted;
    
    OPEN client_cursor;
    FETCH NEXT FROM client_cursor INTO @new_client_id;
    
    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT INTO client_program (client_id, program_id, start_date, end_date)
        VALUES (@new_client_id, @trial_program_id, GETDATE(), DATEADD(MONTH, 1, GETDATE()));
        
        FETCH NEXT FROM client_cursor INTO @new_client_id;
    END
    
    CLOSE client_cursor;
    DEALLOCATE client_cursor;
END;
GO



--Демонстрация trg_DeleteSeverelyOverdueClients
BEGIN TRANSACTION;

SELECT * FROM vOverduePayments 

UPDATE payments 
SET paid = 0 
WHERE client_id = 10;

SELECT * FROM clients

ROLLBACK TRANSACTION; 


--Демонстрация trg_CheckClientProgramDates
BEGIN TRANSACTION;

BEGIN TRY
    INSERT INTO client_program (client_id, program_id, start_date, end_date)
    VALUES (11, 2, '2026-01-01', '2025-01-01'); 
END TRY
BEGIN CATCH
    PRINT ERROR_MESSAGE();
END CATCH

ROLLBACK TRANSACTION; 


--Демонстрация trg_AutoAssignTrialProgram
BEGIN TRANSACTION;

INSERT INTO clients (firstname, middlename, lastname, phone, email, age)
VALUES ('Новый', 'Тестовый', 'Клиент', '+79160000000', 'test.client@example.com', 18);

DECLARE @new_client_id INT = SCOPE_IDENTITY();

SELECT * FROM clients;

SELECT * FROM client_program;

ROLLBACK TRANSACTION; 


