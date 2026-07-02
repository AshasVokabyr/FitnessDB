RESTORE FILELISTONLY FROM DISK = 'D:\ад+йдг\Gym.bak';

RESTORE DATABASE Gym FROM DISK = 'D:\ад+йдг\Gym.bak' WITH
MOVE 'Gym' TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.HONORMCGREGOR\MSSQL\DATA\Gym.mdf',
MOVE 'Gym_log' TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.HONORMCGREGOR\MSSQL\DATA\Gym_log.ldf';

ALTER AUTHORIZATION ON DATABASE:: Gym TO sa;
