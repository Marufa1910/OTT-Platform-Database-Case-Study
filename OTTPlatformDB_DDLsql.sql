
---1.Create a 3NF database 

USE master
GO
IF DB_ID('OTTPlatformDB') IS NOT NULL
DROP DATABASE OTTPlatformDB
GO

CREATE DATABASE OTTPlatformDB
ON(
NAME=OTTPlatformDB_Data,
FILENAME='C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\OTTPlatformDB.mdf',
SIZE=25MB,
MAXSIZE=100MB,
FILEGROWTH=5%
)
Log ON(
NAME=OTTPlatformDB_Log,
FILENAME='C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\OTTPlatformDB.ldf',
SIZE=2MB,
MAXSIZE=10MB,
FILEGROWTH=1%
)

USE OTTPlatformDB
GO

CREATE TABLE Genre(
GenreID INT PRIMARY KEY NOT NULL,
GenreName VARCHAR(20) NOT NULL
)

CREATE TABLE SubscriptionPlan(
PlanID INT PRIMARY KEY NOT NULL,
PlanName VARCHAR(30) NOT NULL,
SubscriptionCost DECIMAL(8,2) NOT NULL,
CurrencyID CHAR(3) NOT NULL DEFAULT 'BDT',
ValidityInDays INT NOT NULL  
)

CREATE TABLE Users(
UserID INT PRIMARY KEY NOT NULL,
UserDateOfBirth DATE NULL,
FirstName VARCHAR(15) NULL,
LastName VARCHAR(15) NULL,
UserEmail VARCHAR(50) NOT NULL UNIQUE,
UserPassword VARCHAR(50) NOT NULL
)

CREATE TABLE PaymentMethod(
PaymentMethodID VARCHAR(4) PRIMARY KEY NOT NULL,
PaymentMethodName VARCHAR(10) NOT NULL
)

CREATE TABLE Payment(
PaymentID INT PRIMARY KEY NOT NULL,
PaymentDate DATETIME NOT NULL DEFAULT GETDATE(),
PaymentMethodID VARCHAR(4) NOT NULL REFERENCES PaymentMethod(PaymentMethodID),
UserID INT NOT NULL REFERENCES Users(UserID),
PlanID INT NOT NULL REFERENCES SubscriptionPlan(PlanID)
)

CREATE TABLE Subscription (
UserID INT NOT NULL REFERENCES Users(UserID),
PlanID INT NOT NULL REFERENCES SubscriptionPlan(PlanID),
PaymentID INT NOT NULL REFERENCES Payment(PaymentID),
StartDate DATETIME NOT NULL,  
EndDate DATETIME NOT NULL,   
PRIMARY KEY (UserID, PlanID, PaymentID)
)

CREATE TABLE ContentType(
ContentTypeID VARCHAR(3) PRIMARY KEY,
ContentTypeName VARCHAR(20) NOT NULL
)
CREATE TABLE ContentStatus(
ContentStatusID VARCHAR(3) PRIMARY KEY,
ContentStatusName VARCHAR(10) NOT NULL
)

CREATE TABLE Contents(
ContentID INT PRIMARY KEY NOT NULL,
ContentTitle VARCHAR(255) NOT NULL,
ContentDescription TEXT NULL,
GenreID INT NOT NULL REFERENCES Genre(GenreID),
ContentTypeID VARCHAR(3) REFERENCES ContentType(ContentTypeID),
ContentStatusID VARCHAR(3) REFERENCES ContentStatus(ContentStatusID),
ReleaseDate DATETIME NOT NULL
)


CREATE TABLE SeriesContents(
SeriesID INT IDENTITY(501,1) PRIMARY KEY,
ContentID INT NOT NULL REFERENCES Contents(ContentID)
)

CREATE TABLE Episodes(
SeriesID INT REFERENCES SeriesContents(SeriesID),
SeasonNumber INT NOT NULL,
EpisodeNumber INT NOT NULL,
EpisodeTitle VARCHAR(255) NOT NULL,
Duration TIME NOT NULL,
ReleaseDate DATETIME NOT NULL,
PRIMARY KEY(SeriesID, SeasonNumber, EpisodeNumber)
)

CREATE TABLE UserHistory (
HistoryID INT IDENTITY(601,1) PRIMARY KEY NOT NULL, 
UserID INT NOT NULL REFERENCES Users(UserID),
ContentID INT NULL REFERENCES Contents(ContentID),
SeriesID INT NULL REFERENCES SeriesContents(SeriesID),
SeasonNumber INT NULL, 
EpisodeNumber INT NULL,
FOREIGN KEY (SeriesID, SeasonNumber, EpisodeNumber) REFERENCES Episodes(SeriesID, SeasonNumber, EpisodeNumber),
WatchDateTime DATETIME DEFAULT CURRENT_TIMESTAMP)

----------------VIEW------------

---10 Create a view to get the Total Revenue for Current Paid Users.

CREATE VIEW vu_TotalRevenueForCurrentPaidUser
AS
SELECT COUNT(s.UserID) AS TotalPaidUser,SUM(sp.SubscriptionCost) AS TotalRevenue
FROM Subscription AS s JOIN SubscriptionPlan AS sp ON s.PlanID=sp.PlanID
WHERE s.EndDate > GETDATE()


------------PROCEDURE---------

/*--11. Create stored procedures to insert, update, delete data for 
SubscriptionPlan and show use of output parameter.*/

IF OBJECT_ID('spManageSubscriptionPlan') IS NOT NULL
DROP PROCEDURE spManageSubscriptionPlan
GO

CREATE PROCEDURE spManageSubscriptionPlan
@Operation CHAR(1),           
@PlanID INT,            
@PlanName VARCHAR(30), 
@SubscriptionCost DECIMAL(8,2),
@ValidityInDays INT, 
@name varchar (15) OUTPUT,
@ReturnCount int OUTPUT
AS
BEGIN
IF @Operation ='S'
BEGIN 
SELECT * FROM SubscriptionPlan
END
IF @Operation  = 'I'
BEGIN
INSERT INTO SubscriptionPlan (PlanID, PlanName, SubscriptionCost, ValidityInDays)
VALUES (@PlanID, @PlanName, @SubscriptionCost, @ValidityInDays)
END
ELSE IF @Operation  = 'U'
BEGIN
UPDATE SubscriptionPlan
SET 
PlanName = @PlanName,
SubscriptionCost = @SubscriptionCost,
ValidityInDays = @ValidityInDays
WHERE PlanID = @PlanID
END
IF @Operation ='D'
BEGIN 
DELETE FROM SubscriptionPlan WHERE PlanID = @PlanID 
END
IF @Operation='O'
BEGIN 
SELECT @name=@PlanName FROM SubscriptionPlan WHERE PlanID = @PlanID 
END
IF @Operation ='R'
BEGIN 
SELECT @ReturnCount=COUNT(*) FROM SubscriptionPlan
RETURN @ReturnCount
END
END
GO

----justify

EXEC spManageSubscriptionPlan 'S', NULL, NULL, NULL, NULL, NULL, NULL
GO
DECLARE @n VARCHAR(15), @c INT
EXEC spManageSubscriptionPlan 'I', 207, 'Monthly Lite', 79.50, 30, @n OUTPUT, @c OUTPUT
GO

DECLARE @n VARCHAR(15), @c INT
EXEC spManageSubscriptionPlan 'U', 207, 'Monthly Lite Pro', 99.00, 30, @n OUTPUT, @c OUTPUT
GO

DECLARE @n VARCHAR(15), @c INT 
EXEC spManageSubscriptionPlan 'D', 207, NULL, NULL, NULL, @n OUTPUT, @c OUTPUT
GO

DECLARE @n VARCHAR(15), @c INT
EXEC spManageSubscriptionPlan 'R', NULL, NULL, NULL, NULL, @n OUTPUT, @c OUTPUT 
SELECT 'Plan Count: ' + CAST(@c AS VARCHAR)


--12.Non clusterd index

CREATE NONCLUSTERED INDEX IX_ContentTypeName
ON ContentType (ContentTypeName)
GO


----13.Scaler function

IF OBJECT_ID('fnScalerGenreName') IS NOT NULL
DROP FUNCTION fnScalerGenreName
GO

CREATE FUNCTION fnScalerGenreName
(@GenreID INT)
RETURNS VARCHAR(20)
AS
BEGIN
DECLARE @Name VARCHAR(20)
SELECT @Name = GenreName
FROM Genre
WHERE GenreID = @GenreID
RETURN @Name
END
GO

----14.Table valued function

IF OBJECT_ID('fnGetPlansByValidity') IS NOT NULL
DROP FUNCTION fnGetPlansByValidity
GO

CREATE FUNCTION dbo.fnGetPlansByValidity (@Days INT)
RETURNS TABLE
AS
RETURN
(SELECT PlanName,SubscriptionCost,ValidityInDays FROM SubscriptionPlan
WHERE ValidityInDays = @Days)

GO


-- 15.Create the Multi-Statement Table-Valued Function

IF OBJECT_ID('fn_GetUserRevenueSummary') IS NOT NULL
DROP FUNCTION fn_GetUserRevenueSummary
GO

CREATE FUNCTION dbo.fn_GetUserRevenueSummary (@UserID INT)
RETURNS @RevenueSummary TABLE
(UserName VARCHAR(100),TotalLifetimeRevenue MONEY,CurrentPlanName VARCHAR(50))
AS
BEGIN
DECLARE @TotalRevenue MONEY
DECLARE @CurrentPlan VARCHAR(50)
DECLARE @FullName VARCHAR(100)

SELECT @TotalRevenue = SUM(sp.SubscriptionCost)
FROM Payment AS p JOIN SubscriptionPlan AS sp ON p.PlanID = sp.PlanID WHERE p.UserID = @UserID

SELECT TOP 1 @CurrentPlan = sp.PlanName
FROM Subscription AS s JOIN SubscriptionPlan AS sp ON s.PlanID = sp.PlanID
WHERE s.UserID = @UserID AND s.EndDate > GETDATE()
ORDER BY s.EndDate DESC

SELECT @FullName = FirstName + ' ' + LastName FROM Users
WHERE UserID = @UserID;

INSERT INTO @RevenueSummary (UserName, TotalLifetimeRevenue, CurrentPlanName)
VALUES (@FullName, COALESCE(@TotalRevenue, 0.00), COALESCE(@CurrentPlan, 'None (Expired/AVOD)'))

RETURN
END
GO

----------TRIGGER--------------
----16.Instead of Trigger With RaiseError

IF OBJECT_ID('tr_PreventBulkPlanUpdateDelete') IS NOT NULL
DROP TRIGGER tr_PreventBulkPlanUpdateDelete
GO

CREATE TRIGGER tr_PreventBulkPlanUpdateDelete
ON SubscriptionPlan

INSTEAD OF UPDATE, DELETE
AS
BEGIN
IF (SELECT COUNT(*) FROM deleted) > 1 OR (SELECT COUNT(*) FROM inserted) > 1
BEGIN
RAISERROR('BULK update or delete on SubscriptionPlan is not allowed. Please modify one plan at a time.', 16, 1)
ROLLBACK TRANSACTION;
END
ELSE
BEGIN
IF EXISTS (SELECT * FROM deleted) AND NOT EXISTS (SELECT * FROM inserted)
BEGIN
DELETE FROM SubscriptionPlan WHERE PlanID IN (SELECT PlanID FROM deleted);
END
IF EXISTS (SELECT * FROM deleted) AND EXISTS (SELECT * FROM inserted)
BEGIN
UPDATE sp
SET sp.PlanName = i.PlanName,sp.SubscriptionCost = i.SubscriptionCost,sp.ValidityInDays = i.ValidityInDays
FROM SubscriptionPlan AS sp JOIN inserted AS i 
ON sp.PlanID = i.PlanID
END
END
END
GO

---17.A).After Trigger for inserted & deleted data

IF OBJECT_ID('tr_AfterInsertGenre') IS NOT NULL
DROP TRIGGER tr_AfterInsertGenre
GO

CREATE TRIGGER tr_AfterInsertGenre
ON Genre
AFTER Insert,UPDATE
AS
SELECT * FROM deleted
SELECT * FROM inserted

GO

------justify
INSERT INTO Genre
VALUES
(13,'News')


GO

-----17.B).After Delete With Rollback

IF OBJECT_ID('tr_AfterDELETEGenre') IS NOT NULL
DROP TRIGGER tr_AfterDELETEGenre
GO
CREATE TRIGGER tr_AfterDELETEGenre
ON Genre
AFTER Delete
AS
SELECT * FROM deleted
ROLLBACK

----justify
DELETE FROM Genre WHERE GenreName='Politics'

--40. CREATE LOGIN: 
CREATE LOGIN ott_admin_login
WITH PASSWORD = 'StrongPassword!789',
CHECK_POLICY = ON;
GO

USE OTTPlatformDB
GO

-- 41. CREATE USER: 
CREATE USER ott_admin_user FOR LOGIN ott_admin_login;
GO


-- 42. GRANT: 

GRANT SELECT, INSERT, UPDATE, DELETE ON OBJECT::Contents TO ott_admin_user;
GO

-- 43. REVOKE: 

REVOKE INSERT ON OBJECT::Contents TO ott_admin_user;
GO

---44.ALTER LOGIN:DISABLE

USE master;
GO

ALTER LOGIN ott_admin_login DISABLE;
GO

---45.ALTER LOGIN:ENABLE

ALTER LOGIN ott_admin_login ENABLE;
GO


-- 46. DROP USER: 
USE OTTPlatformDB
GO

REVOKE SELECT, UPDATE, DELETE ON OBJECT::Contents TO ott_admin_user;
GO

DROP USER ott_admin_user;
GO

-- 47. DROP LOGIN: 
USE master;
GO

DROP LOGIN ott_admin_login;
GO



