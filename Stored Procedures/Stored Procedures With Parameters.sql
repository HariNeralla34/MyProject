
DECLARE @n INT = 10;
DECLARE @a BIGINT = 0, @b BIGINT = 1, @c BIGINT;
DECLARE @i INT = 1;

PRINT @a;
PRINT @b;

WHILE @i <= @n - 2
BEGIN
    SET @c = @a + @b;
    PRINT @c;

    SET @a = @b;
    SET @b = @c;

    SET @i = @i + 1;
END;


CREATE TABLE #TEMP(CNAME VARCHAR(50), SALES INT )

INSERT INTO #TEMP VALUES ('TATA',50),('TATA',40),('TATA',70),('TATA',60),
('KIA',50),('KIA',60),('KIA',70),('KIA',80),
('RE',80),('RE',90),('RE',100),('RE',200)

SELECT * FROM #TEMP
WHERE CNAME NOT IN(
SELECT DISTINCT CNAME FROM
(
SELECT *,LEAD(SALES) OVER(PARTITION BY CNAME ORDER BY CNAME) AS LG, (LEAD(SALES) OVER(PARTITION BY CNAME ORDER BY CNAME)-SALES) AS DIFF 
FROM #TEMP
) T
WHERE DIFF<0)



--------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE DATABASE StoredProcedures

USE StoredProcedures

CREATE TABLE Employees
(
    EmpID INT,
    EmpName VARCHAR(50),
    Salary INT
);

INSERT INTO Employees VALUES
(1,'Hari',50000),
(2,'Ravi',60000);

CREATE PROCEDURE sp_GetEmployee
    @EmpID INT
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE EmpID = @EmpID;
END

EXEC sp_GetEmployee @EmpID = 1;

CREATE PROCEDURE sp_GetEmployeeCount
    @TotalCount INT OUTPUT
AS
BEGIN
    SELECT @TotalCount = COUNT(*)
    FROM Employees;
END

DECLARE @Cnt INT;

EXEC sp_GetEmployeeCount @TotalCount = @Cnt OUTPUT;

SELECT @Cnt AS EmployeeCount;


CREATE PROCEDURE sp_GetEmployeesBySalary
    @Salary INT = NULL
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE Salary = ISNULL(@Salary, Salary);
END

EXEC sp_GetEmployeesBySalary 50000;


CREATE TYPE EmpType AS TABLE
(
    EmpID INT,
    EmpName VARCHAR(50),
    Salary INT
);
 
 CREATE PROCEDURE sp_InsertEmployees
    @EmpList EmpType READONLY
AS
BEGIN
    INSERT INTO Employees
    SELECT * FROM @EmpList;
END

DECLARE @EmpData EmpType;

INSERT INTO @EmpData VALUES
(3,'Suresh',70000),
(4,'Mahesh',80000);

EXEC sp_InsertEmployees @EmpList = @EmpData;

