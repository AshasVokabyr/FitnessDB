--Функция для подбора оптимальной программы (возраст + сложность)
CREATE OR ALTER FUNCTION fn_RecommendProgram(
    @age INT,
    @preferred_difficulty INT
)
RETURNS TABLE
AS
RETURN (
    SELECT TOP 3 
        p.program_id,
        p.name,
        pl.level_name,
        pl.age_category,
        pl.difficulty,
        ABS(pl.difficulty - @preferred_difficulty) AS diff_match
    FROM programs AS p
    JOIN program_levels AS pl 
    ON p.program_id = pl.program_id
    WHERE pl.age_category = 
        CASE 
            WHEN @age < 18 THEN 'дети'
            ELSE 'взрослые'
        END
    ORDER BY diff_match
);
GO


--Функция для расчета загруженности инструктора (часов в неделю)
CREATE OR ALTER FUNCTION fn_InstructorWorkload(@instructor_id INT)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @total_hours DECIMAL(5,2);
    
    SELECT @total_hours = SUM(
        DATEDIFF(MINUTE, gs.start_time, gs.end_time) / 60.0
    )
    FROM groups AS g
    JOIN group_schedule AS gs 
    ON g.group_id = gs.group_id
    WHERE g.instructor_id = @instructor_id
      AND g.end_date >= GETDATE();
    
    RETURN ISNULL(@total_hours, 0);
END;
GO

--Функция для проверки архивации программы клиента
CREATE OR ALTER FUNCTION fn_IsProgramArchived(@client_id INT, @program_id INT)
RETURNS BIT
AS
BEGIN
    DECLARE @is_archived BIT;
    
    SELECT @is_archived = 
        CASE 
            WHEN end_date < GETDATE() THEN 1
            ELSE 0
        END
    FROM client_program
    WHERE client_id = @client_id 
      AND program_id = @program_id;
    
    RETURN ISNULL(@is_archived, 0);
END;
GO


--Демонстрация fn_RecommendProgram
BEGIN TRANSACTION;
    SELECT * FROM dbo.fn_RecommendProgram(25, 4);
ROLLBACK TRANSACTION;


--fn_InstructorWorkload
BEGIN TRANSACTION;
    SELECT 
        i.lastname,
        dbo.fn_InstructorWorkload(i.instructor_id) AS weekly_hours
    FROM instructors AS i;
ROLLBACK TRANSACTION;


--Демонстрация fn_IsProgramArchived
BEGIN TRANSACTION;
    SELECT 
        c.client_id,
        p.name AS program_name,
        dbo.fn_IsProgramArchived(c.client_id, p.program_id) AS is_archived
    FROM clients AS c
    JOIN client_program AS cp 
    ON c.client_id = cp.client_id
    JOIN programs AS p 
    ON cp.program_id = p.program_id;
ROLLBACK TRANSACTION;
