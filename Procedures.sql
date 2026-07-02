--Процедура для учета загруженности всех инструкторов
CREATE OR ALTER PROCEDURE sp_CalculateInstructorsWorkload
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        i.instructor_id,
        i.lastname + ' ' + i.firstname AS Instructor,
        dbo.fn_InstructorWorkload(i.instructor_id) AS HoursPerWeek,
        CASE 
            WHEN dbo.fn_InstructorWorkload(i.instructor_id) > 40 THEN 'Высокая'
            WHEN dbo.fn_InstructorWorkload(i.instructor_id) > 20 THEN 'Средняя'
            ELSE 'Низкая'
        END AS Нагрузка
    FROM instructors AS i
    ORDER BY HoursPerWeek DESC;
END;
GO


--Процедура для архивации завершенных программ клиента
CREATE OR ALTER PROCEDURE sp_ArchiveCompletedPrograms
    @client_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @program_id INT;

    DECLARE archive_cursor CURSOR FOR 
        SELECT client_id, program_id
        FROM client_program
        WHERE dbo.fn_IsProgramArchived(client_id, program_id) = 1;

    OPEN archive_cursor;
    FETCH NEXT FROM archive_cursor INTO @client_id, @program_id;
    
    WHILE @@FETCH_STATUS = 0
    BEGIN

        INSERT INTO client_program_archive (client_id, program_id, start_date, end_date)
        SELECT client_id, program_id, start_date, end_date
        FROM client_program
        WHERE client_id = @client_id AND program_id = @program_id
        AND NOT EXISTS (
          SELECT 1 FROM client_program_archive cpa
          WHERE cpa.client_id = client_program.client_id
            AND cpa.program_id = client_program.program_id
            AND cpa.end_date = client_program.end_date
        );

        

        FETCH NEXT FROM archive_cursor INTO @client_id, @program_id;
    END

    CLOSE archive_cursor;
    DEALLOCATE archive_cursor;

    PRINT 'Архивировано ' + CAST(@@ROWCOUNT AS VARCHAR) + ' записей';
END;
GO


--Хранимая процедура для подбора оптимальной программы
CREATE OR ALTER PROCEDURE sp_RecommendProgramForClient
    @client_id INT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @age INT;
    DECLARE @preferred_difficulty INT = 5; 
    
    SELECT @age = age 
    FROM clients 
    WHERE client_id = @client_id;
    
    SELECT 
        r.program_id,
        r.name AS program_name,
        r.level_name,
        r.age_category,
        r.difficulty,
        r.diff_match AS match_score,
        CASE 
            WHEN EXISTS (
                SELECT 1 
                FROM client_program AS cp 
                WHERE cp.client_id = @client_id 
                AND cp.program_id = r.program_id
                AND cp.end_date >= GETDATE()
            ) THEN 'Уже записан'
            ELSE 'Доступно для записи'
        END AS status
    FROM dbo.fn_RecommendProgram(@age, @preferred_difficulty) AS r
    ORDER BY r.diff_match ASC;
END;
GO


--Демонстрация sp_CalculateInstructorsWorkload
BEGIN TRANSACTION;
    EXEC sp_CalculateInstructorsWorkload;
ROLLBACK TRANSACTION;
GO


--Демонстрация sp_ArchiveCompletedPrograms
BEGIN TRANSACTION;
    INSERT INTO client_program (client_id, program_id, start_date, end_date)
    VALUES (1, 2, '2023-01-01', '2023-12-31');
    
    EXEC sp_ArchiveCompletedPrograms;
    
    SELECT * FROM client_program_archive;
ROLLBACK TRANSACTION;
GO


--Демонстрация sp_RecommendProgramForClient
BEGIN TRANSACTION;
    SELECT 
        client_id,
        lastname + ' ' + firstname AS client_name,
        age
    FROM clients 
    WHERE client_id = 1;

    EXEC sp_RecommendProgramForClient @client_id = 1;
ROLLBACK TRANSACTION;
GO



