-- Таблица программ
CREATE TABLE programs (
    program_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- Таблица клиентов
CREATE TABLE clients (
    client_id INT IDENTITY(1,1) PRIMARY KEY,
    firstname VARCHAR(100),
    middlename VARCHAR(100),
    lastname VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    registration_date DATE DEFAULT GETDATE()
);

ALTER TABLE clients 
ADD age INT CHECK (age >= 0 AND age <= 120);

-- Таблица связи клиентов с программами
CREATE TABLE client_program (
    client_id INT FOREIGN KEY REFERENCES clients(client_id) ON DELETE CASCADE,
    program_id INT FOREIGN KEY REFERENCES programs(program_id),
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (client_id, program_id)
);

-- Таблица уровней программ
CREATE TABLE program_levels (
    program_id INT FOREIGN KEY REFERENCES programs(program_id),
    level_id INT,
    level_name VARCHAR(50) NOT NULL,
    age_category VARCHAR(30), 
    difficulty INT CHECK (difficulty BETWEEN 1 AND 10),
    PRIMARY KEY (program_id, level_id)
);

-- Таблица инструкторов
CREATE TABLE instructors (
    instructor_id INT IDENTITY(1,1) PRIMARY KEY,
    firstname VARCHAR(100),
    middlename VARCHAR(100),
    lastname VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    registration_date DATE DEFAULT GETDATE()
);

-- Таблица связи инструкторов с программами
CREATE TABLE instructor_programs (
    instructor_id INT FOREIGN KEY REFERENCES instructors(instructor_id) ON DELETE CASCADE,
    program_id INT FOREIGN KEY REFERENCES programs(program_id) ON DELETE CASCADE,
    role VARCHAR(50),
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (instructor_id, program_id)
);

-- Таблица групп
CREATE TABLE groups (
    group_id INT IDENTITY(1,1) PRIMARY KEY,
    program_id INT FOREIGN KEY REFERENCES programs(program_id),
    instructor_id INT FOREIGN KEY REFERENCES instructors(instructor_id),
    start_date DATE,
    end_date DATE
);

-- Таблица расписания групп
CREATE TABLE group_schedule (
    schedule_id INT IDENTITY(1,1) PRIMARY KEY,
    group_id INT FOREIGN KEY REFERENCES groups(group_id) ON DELETE CASCADE,
    weekday INT CHECK (weekday BETWEEN 1 AND 7),
    start_time TIME,
    end_time TIME
);

-- Таблица цен
CREATE TABLE pricing (
    price_id INT IDENTITY(1,1) PRIMARY KEY,
    program_id INT FOREIGN KEY REFERENCES programs(program_id),
    base_price DECIMAL(10,2),
    discount_percent DECIMAL(5,2) DEFAULT 0,
    line_total AS (base_price * (100 - discount_percent) / 100) PERSISTED
);

-- Таблица платежей
CREATE TABLE payments (
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    price_id INT FOREIGN KEY REFERENCES pricing(price_id),
    client_id INT FOREIGN KEY REFERENCES clients(client_id) ON DELETE CASCADE,
    amount DECIMAL(10,2),
    line_total DECIMAL(10,2),
    payment_date DATE DEFAULT GETDATE(),
    paid BIT DEFAULT 1
);


--Архив
CREATE TABLE client_program_archive(
    archive_id INT IDENTITY(1,1) PRIMARY KEY,
    client_id INT,
    program_id INT,
    start_date DATE,
    end_date DATE,
    archive_date DATE DEFAULT GETDATE()
);