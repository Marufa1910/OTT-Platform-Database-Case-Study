USE OTTPlatformDB
GO

---Quest:02 Insert Records into tables using Script.

INSERT INTO Genre(GenreID, GenreName)
VALUES
(1,'Action'),
(2,'Comedy'),
(3,'Documentary'),
(4,'Drama'),
(5,'Thriller'),
(6,'Horror'),
(7,'SciFi_Fantasy'),
(8,'Romance'),
(9,'Animation'),  
(10,'Kids_Family'),
(11,'Educational')

INSERT INTO SubscriptionPlan (PlanID, PlanName, SubscriptionCost, CurrencyID, ValidityInDays)
VALUES
(201,'Monthly_Basic_AVOD', 0.00, 'BDT', 30),
(202,'Monthly_Standard_SVOD', 199.00, 'BDT', 30),
(203,'Monthly_Premium_SVOD', 399.00, 'BDT', 30),
(204,'Annual Standard SVOD', 1099.00, 'BDT', 365),
(205,'Annual Premium SVOD', 1499.00, 'BDT', 365)

INSERT INTO Users (UserID, UserDateOfBirth, FirstName, LastName, UserEmail, UserPassword)
VALUES
(101,'1998-06-10', 'Marufa', 'Monjuri', 'marufa@gmail.com', 'pass123'),
(102,'1995-08-25', 'Rifa', 'Ahmed', 'rifa@gmail.com', 'secret123'),
(103,'1994-07-5', 'Rahat', 'Sarker', 'rahat43@gmail.com', '7722f123'),
(104,'1996-08-2', 'Khusi', 'Akter', 'ksh1233@gmail.com', 's123k'),
(105,'1999-03-17', 'Nayeem', 'Hassan', 'nayeem98@gmail.com', 'npass56'),
(106,'2000-11-21', 'Tania', 'Rahman', 'tania_r@outlook.com', 'tanPass22'),
(107,'1993-12-29', 'Shafi', 'Islam', 'shafi.i@gmail.com', 'shaFi77'),
(108,'1997-09-15', 'Rini', 'Chowdhury', 'rini.c22@gmail.com', 'rini@123'),
(109,'1992-05-11', 'Arif', 'Miah', 'arifmiah90@yahoo.com', 'aMi456'),
(110,'1998-10-05', 'Faria', 'Kabir', 'faria.kabir@gmail.com', 'fk_pass1')

INSERT INTO PaymentMethod (PaymentMethodID, PaymentMethodName)
VALUES
('PM1', 'Cash'),
('PM2', 'Credit')


INSERT INTO Payment (PaymentID, PaymentDate, PaymentMethodID, UserID, PlanID)
VALUES
(301,'2025-02-02','PM1',101,202), 
(302,'2025-01-01','PM2',102,203), 
(303,'2025-02-25','PM2',104,204), 
(304,'2025-04-10','PM1',105,203), 
(305,'2025-04-15','PM2',106,202), 
(306,'2025-05-01','PM2',107,205), 
(307,'2025-06-03','PM1',109,203), 
(308,'2025-07-01','PM2',110,202),
(309,'2025-05-05','PM1',102,205),
(310,'2025-09-15','PM1',110,204)

INSERT INTO Subscription (UserID, PlanID, PaymentID, StartDate, EndDate)
SELECT p.UserID,p.PlanID,p.PaymentID,p.PaymentDate AS StartDate,
DATEADD(DAY, sp.ValidityInDays, p.PaymentDate) AS EndDate
FROM Payment AS p JOIN SubscriptionPlan AS sp ON p.PlanID = sp.PlanID
WHERE sp.PlanID IN(202,203,204,205)

INSERT INTO ContentType (ContentTypeID, ContentTypeName)
VALUES 
('CT1', 'Standalone_video'), 
('CT2', 'Series')

INSERT INTO ContentStatus (ContentStatusID, ContentStatusName)
VALUES 
('CS1', 'Free'), 
('CS2', 'Paid')

INSERT INTO Contents (ContentID, ContentTitle, ContentDescription, GenreID, ContentTypeID, ContentStatusID, ReleaseDate)
VALUES
(401, 'The Lost Kingdom', 'An epic action series set in ancient times.', 1, 'CT2', 'CS2', '2023-05-01'), 
(402, 'Laughing Out Loud', 'A stand-up comedy movie.', 2, 'CT1', 'CS1', '2024-02-15'),      
(403, 'Crimson Shadows', 'A thriller series following a detective solving a web of crimes.', 5, 'CT2', 'CS2', '2023-06-10'),    
(404, 'City Lights', 'A romantic drama series about love and dreams in a big city.', 8, 'CT2', 'CS2', '2022-11-20'),      
(405, 'Space Journey', 'A sci-fi adventure.', 7, 'CT1', 'CS1', '2024-07-12'),     
(406, 'The Last Sunset', 'A romantic movie about love and loss.', 8, 'CT1', 'CS2', '2023-12-05')

INSERT INTO SeriesContents (ContentID)
SELECT ContentID
FROM Contents
WHERE ContentTypeID = 'CT2'

INSERT INTO Episodes (SeriesID, SeasonNumber, EpisodeNumber, EpisodeTitle, Duration, ReleaseDate)
VALUES
(501, 1, 1, 'The Beginning', '00:42:00', '2023-05-01'),
(501, 1, 2, 'Rise of the Warrior', '00:45:00', '2023-05-08'),
(501, 1, 3, 'Betrayal and Blood', '00:43:00', '2023-05-15'),
(502, 1, 1, 'Undercover Mission', '00:40:00', '2023-06-10'),
(502, 1, 2, 'The Double Game', '00:41:00', '2023-06-17'),
(502, 2, 1, 'New Assignment', '00:43:00', '2024-03-01'),
(503, 1, 1, 'A Timeless Meeting', '00:45:00', '2023-08-02'),
(503, 1, 2, 'The Clock Turns Back', '00:46:00', '2023-08-09')

INSERT INTO UserHistory (UserID, ContentID, SeriesID, SeasonNumber, EpisodeNumber, WatchDateTime)
VALUES
(101, NULL, 501, 1, 2, '2025-10-15 20:45:00'), 
(102, 402, NULL, NULL, NULL, '2025-09-12 19:30:00'),
(103, 405, NULL, NULL, NULL, '2025-08-03 21:10:00'),
(104, NULL, 503, 1, 1, '2025-07-25 22:00:00'),
(105, 405, NULL, NULL, NULL, '2025-10-01 18:15:00'),
(106, 406, NULL, NULL, NULL, '2025-09-10 23:30:00'),
(107, NULL, 502, 2, 1, '2025-08-19 20:05:00'),
(108, NULL, 501, 1, 1, '2025-09-15 15:00:00'),
(109, 402, NULL, NULL, NULL, '2025-07-01 18:40:00'),
(110, 406, NULL, NULL, NULL, '2025-06-11 22:15:00')

-------JON ALL TABLE To Showcase the OTT Platform table Summary--------------

SELECT u.FirstName + ' ' + u.LastName AS UserName,u.UserEmail,
CASE
WHEN p.PaymentID IS NULL THEN 'N/A' 
ELSE CONVERT(VARCHAR, p.PaymentID)
END AS PaymentID,
COALESCE(sp.PlanName, 'Monthly_Basic_AVOD') AS PlanName,
COALESCE(sp.SubscriptionCost, 0.00) AS SubscriptionCost,
CONVERT(date, p.PaymentDate) AS PaymentDate,pm.PaymentMethodName,
COALESCE(c.ContentTitle, c_series.ContentTitle) AS ContentTitle,
COALESCE(ct_movie.ContentTypeName, ct_series.ContentTypeName) AS ContentTypeName,
COALESCE(cs_movie.ContentStatusName, cs_series.ContentStatusName) AS ContentStatusName,
COALESCE(g_movie.GenreName, g_series.GenreName) AS GenreName

FROM Users AS u LEFT JOIN Payment AS p ON u.UserID = p.UserID 
LEFT JOIN SubscriptionPlan AS sp ON p.PlanID = sp.PlanID
LEFT JOIN PaymentMethod AS pm ON p.PaymentMethodID = pm.PaymentMethodID
JOIN UserHistory AS uh ON u.UserID = uh.UserID
LEFT JOIN Contents AS c ON uh.ContentID = c.ContentID
LEFT JOIN ContentType AS ct_movie ON c.ContentTypeID = ct_movie.ContentTypeID
LEFT JOIN ContentStatus AS cs_movie ON c.ContentStatusID = cs_movie.ContentStatusID
LEFT JOIN Genre AS g_movie ON c.GenreID = g_movie.GenreID
LEFT JOIN SeriesContents AS sc ON uh.SeriesID = sc.SeriesID
LEFT JOIN Contents AS c_series ON sc.ContentID = c_series.ContentID 
LEFT JOIN ContentType AS ct_series ON c_series.ContentTypeID = ct_series.ContentTypeID
LEFT JOIN ContentStatus AS cs_series ON c_series.ContentStatusID = cs_series.ContentStatusID
LEFT JOIN Genre AS g_series ON c_series.GenreID = g_series.GenreID

ORDER BY UserName
GO

---03. Write a DELETE query for any one table of your project.

SELECT * FROM Users AS u  LEFT JOIN UserHistory AS uh ON u.UserID=uh.UserID

DELETE FROM UserHistory
WHERE UserID = 103 AND ContentID = 405
GO

--Justify
SELECT * FROM Users AS u  LEFT JOIN UserHistory AS uh ON u.UserID=uh.UserID
SELECT * FROM Users AS u  JOIN UserHistory AS uh ON u.UserID=uh.UserID
GO

---4. Write an UPDATE query for any one table of your project.

UPDATE Users SET UserEmail = 'rini.1234@gmail.com'
WHERE UserID = 108
GO

--justify
SELECT * FROM Users
WHERE UserID = 108
GO

---5. Using SELECT INTO to create a table.

SELECT u.UserID,u.FirstName,u.LastName,s.PlanID INTO AnnualPremiumUser
FROM Users AS u LEFT JOIN Subscription AS s
ON u.UserID=s.UserID
WHERE s.PlanID IN(204,205)
GO

----6.Write a Query to delete a table Column.
ALTER TABLE AnnualPremiumUser
DROP Column LastName

---justify
SELECT * FROM AnnualPremiumUser
GO

----7.Write a script to delete a table.

IF OBJECT_ID('dbo.AnnualPremiumUser') IS NOT NULL
DROP TABLE dbo.AnnualPremiumUser
GO

 /*8. Join query to retrieve the most-watched content by Paid User 
using Group By and Having Clause.*/

SELECT TOP 2
COALESCE(c_movie.ContentTitle, c_series.ContentTitle) AS MostWatchedTitle,
COUNT(*) AS WatchCount FROM UserHistory AS uh JOIN Users AS u ON uh.UserID = u.UserID
JOIN Payment AS p ON u.UserID = p.UserID 
LEFT JOIN Contents AS c_movie ON uh.ContentID = c_movie.ContentID 
LEFT JOIN SeriesContents AS sc ON uh.SeriesID = sc.SeriesID 
LEFT JOIN Contents AS c_series ON sc.ContentID = c_series.ContentID
GROUP BY COALESCE(c_movie.ContentTitle, c_series.ContentTitle)
HAVING COUNT(*) > 1
ORDER BY WatchCount DESC
GO

/* 9. Write a Non correlated sub-query and correlated sub-query  
to show all the contents with 'Free' status.*/

---Non Correlated
SELECT ContentID, ContentTitle
FROM Contents
WHERE ContentStatusID = (SELECT ContentStatusID FROM ContentStatus
WHERE ContentStatusName = 'Free')
GO

--Correlated
SELECT c.ContentID, c.ContentTitle
FROM Contents c
WHERE EXISTS (SELECT 1 FROM ContentStatus cs
WHERE cs.ContentStatusName = 'Free'
AND cs.ContentStatusID = c.ContentStatusID)
GO


---10 Create a view to get the Total Revenue for Current Paid Users.
SELECT * FROM dbo.vu_TotalRevenueForCurrentPaidUser
GO

-- 11. Create stored procedures to insert, update, delete,output and Return data for SubscriptionPlan.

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
GO

---12.Non clustered index
EXEC sp_helpindex 'ContentType'
GO

---13.Scaler value  function 
SELECT dbo.fnScalerGenreName(2)
GO

-----14.Table valued function
SELECT * FROM dbo.fnGetPlansByValidity(365)
GO

----15.Multi-Statement Table-Valued Function

SELECT * FROM dbo.fn_GetUserRevenueSummary(101)
GO
SELECT * FROM dbo.fn_GetUserRevenueSummary(102)
GO

------------TRIGGER------------

----16.Justify Instead of Trigger

DELETE FROM SubscriptionPlan WHERE PlanID IN (201, 202)
GO

UPDATE SubscriptionPlan SET SubscriptionCost = 499.00 WHERE PlanID IN (202, 204)
GO

----17.Justify AFTER inserted Trigger

SELECT ContentTypeID,ContentTypeName FROM ContentType WHERE ContentTypeID ='CT3'
GO

----18.Use statement of TRANSACTION in your script 

BEGIN TRANSACTION
DECLARE @NewContentID INT = 407
BEGIN TRY
INSERT INTO Contents (ContentID, ContentTitle, GenreID, ContentTypeID, ContentStatusID, ReleaseDate)
VALUES (@NewContentID, 'The Final Test', 1, 'CT1', 'CS2', GETDATE())
IF (SELECT GenreID FROM Contents WHERE ContentID = @NewContentID) = 1 
BEGIN
COMMIT TRANSACTION;
PRINT 'New Paid Content and associated data committed successfully.';
END
ELSE
BEGIN
ROLLBACK TRANSACTION
PRINT 'Content failed business rule check. Transaction rolled back.';
END
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
PRINT 'An error occurred during content insertion. Transaction rolled back.';
THROW
END CATCH
GO

-- 19. Create a Cursor (Insert recent watches into UserHistory)

DECLARE Cur_PaidUserIDs 
CURSOR FOR
SELECT DISTINCT UserID FROM Subscription

OPEN Cur_PaidUserIDs
DECLARE @CurrentUserID INT
DECLARE @ContentIDToWatch INT = 405

FETCH NEXT FROM Cur_PaidUserIDs INTO @CurrentUserID

WHILE @@FETCH_STATUS = 0
BEGIN
INSERT INTO UserHistory (UserID, ContentID, WatchDateTime)
VALUES (@CurrentUserID, @ContentIDToWatch, DATEADD(hour, @CurrentUserID % 10, GETDATE()))

FETCH NEXT FROM Cur_PaidUserIDs INTO @CurrentUserID
END

CLOSE Cur_PaidUserIDs;
DEALLOCATE Cur_PaidUserIDs;

PRINT 'New watch records inserted into UserHistory using a Cursor.';
GO


-- 20.Create a CTE (Find content released in 2023 that are series)

WITH SeriesContent2023 
AS 
(SELECT ContentID,ContentTitle,ReleaseDate,GenreID
FROM Contents WHERE ReleaseDate BETWEEN '2023-01-01' AND '2023-12-31'
AND ContentTypeID = 'CT2')

SELECT CT.ContentTitle,G.GenreName,CT.ReleaseDate
FROM SeriesContent2023 CT
JOIN Genre G ON CT.GenreID = G.GenreID

ORDER BY CT.ReleaseDate
GO

---21.Create a simple Case.

SELECT ContentTypeID,ContentTitle,
CASE ContentTypeID
WHEN 'CT1' THEN 'Movie'
WHEN 'CT2' THEN 'TV Series'
ELSE 'Other'
END
AS Simple_ContentFormat
FROM Contents 
GO

 -----22.Create a Search CASE with WildCard Search

SELECT ContentTitle,ContentStatusID,
CASE
WHEN ContentTitle LIKE '%Kingdom%' THEN 'High Fantasy'
WHEN ContentTitle LIKE '%Laughing%' OR ContentTitle LIKE '%City Lights%' THEN 'Light Viewing'
WHEN ContentStatusID = 'CS2' THEN 'Premium Exclusive'
ELSE 'General Access'
END AS Search_ContentTag
FROM Contents
GO

------ 23. Write NTILE() function to distribute rows 

SELECT C.ContentTitle,G.GenreName,COUNT(UH.HistoryID) AS TotalWatches,
NTILE(2) OVER (ORDER BY COUNT(UH.HistoryID) DESC) AS Top_Half_Group,
NTILE(3) OVER (ORDER BY COUNT(UH.HistoryID) DESC) AS Tertile_Group,
NTILE(4) OVER (ORDER BY COUNT(UH.HistoryID) DESC) AS Quartile_Group
FROM Contents C JOIN Genre G ON C.GenreID = G.GenreID
LEFT JOIN UserHistory UH ON C.ContentID = UH.ContentID
GROUP BY C.ContentTitle, G.GenreName
ORDER BY TotalWatches DESC
GO

-- 24. SUBSTRING: Extract the domain name from the UserEmail.

SELECT TOP 5 UserID,UserEmail AS OriginalEmail,
SUBSTRING(UserEmail, CHARINDEX('@', UserEmail) + 1, LEN(UserEmail)) AS EmailDomain
FROM Users
ORDER BY UserID
GO

---25. REPLACE: Mask the '@' symbol in the UserEmail for a display format.

SELECT TOP 5 UserID,UserEmail AS OriginalEmail,REPLACE(UserEmail, '@', ' [AT] ') AS MaskedEmail
FROM Users
ORDER BY UserID
GO

--- 26. DATEPART: Filter payments that occurred in February (Month 2) of 2025.

SELECT PaymentID,PaymentDate,DATENAME(month, PaymentDate) AS PaymentMonthName
FROM Payment
WHERE DATEPART(month, PaymentDate) = 2
AND DATEPART(year, PaymentDate) = 2025
GO


--27. DATEDIFF: Calculate the number of days passed since the payment was made.

SELECT TOP 5PaymentID,PaymentDate, GETDATE() AS CurrentDate,
DATEDIFF(day, PaymentDate, GETDATE()) AS DaysSincePayment
FROM Payment
ORDER BY PaymentDate
GO

-- 28. DATEADD: Calculate the date 30 days after the original payment date.

SELECT TOP 5 PaymentID,PaymentDate,
DATEADD(day, 30, PaymentDate) AS ProjectedRenewalDate
FROM Payment
ORDER BY PaymentDate
GO

-- 29. IIF: Categorizing subscriptions based on cost

SELECT PlanName, SubscriptionCost,
IIF(SubscriptionCost > 300.00, 'Premium', 'Standard/Basic') AS CostTier
FROM SubscriptionPlan
GO

-- 30. CHOOSE: Mapping GenreID 

SELECT ContentTitle,GenreID,
CHOOSE(GenreID, 'Action Flick', 'Light Comedy', 'Real Life Doc', 'Heartfelt Drama', 'Intense Thriller') AS SimplifiedGenreLabel
FROM Contents
GO

--31. ISNULL: Replacing missing UserDateOfBirth with a default value

SELECT TOP 5 UserID,FirstName,UserDateOfBirth AS OriginalDOB,
ISNULL(UserDateOfBirth, '1900-01-01') AS CleanedDOB
FROM Users
GO

-- 32. COALESCE WITH NULLIF: Displaying User's Full Name
SELECT UserID,COALESCE(NULLIF(FirstName + ' ' + LastName, ' '),UserEmail ) AS PreferredUserIdentifier
FROM Users
GO

-- 33. ROW_NUMBER(): Assigning a unique, sequential number to each user
SELECT UserID, FirstName,
ROW_NUMBER() OVER(ORDER BY FirstName, UserID) AS RowNum
FROM Users
ORDER BY RowNum
GO

-- 34. RANK(): Ranking subscription plans based on cost

SELECT PlanName,SubscriptionCost,
RANK() OVER (ORDER BY SubscriptionCost DESC) AS CostRank
FROM SubscriptionPlan
ORDER BY SubscriptionCost DESC
GO


-- 35. DENSE_RANK(): Ranking subscription plans based on cost 
SELECT PlanName,SubscriptionCost,
DENSE_RANK() OVER (ORDER BY SubscriptionCost DESC) AS DenseCostRank
FROM SubscriptionPlan
ORDER BY SubscriptionCost DESC
GO

--36.Example of CAST
SELECT TOP 5 P.PaymentDate,SP.SubscriptionCost,
CAST(P.PaymentDate AS VARCHAR(20)) strPaymentDate,
CAST(SP.SubscriptionCost AS VARCHAR(10)) strSubscriptionCost,
CAST(SP.SubscriptionCost AS INT) intSubscriptionCost
FROM Payment P
JOIN SubscriptionPlan SP ON P.PlanID = SP.PlanID;
GO

--37.Example of CONVERT
SELECT TOP 5 P.PaymentDate,SP.SubscriptionCost,
 CONVERT(VARCHAR(20), P.PaymentDate) strPaymentDate,
 CONVERT(VARCHAR(20), P.PaymentDate, 1) strPaymentDate1,
 CONVERT(VARCHAR(20), P.PaymentDate, 107) strPaymentDate2,
 CONVERT(VARCHAR(10), SP.SubscriptionCost) strSubscriptionCost1,
 CONVERT(VARCHAR(10), SP.SubscriptionCost, 1) strSubscriptionCost2
FROM Payment P
JOIN SubscriptionPlan SP ON P.PlanID = SP.PlanID;
GO

--38.Example of TRY_CONVERT
SELECT TOP 5 P.PaymentDate,SP.SubscriptionCost,
TRY_CONVERT(VARCHAR(20), P.PaymentDate) strPaymentDate,
TRY_CONVERT(VARCHAR(20), P.PaymentDate, 1) strPaymentDate1,
TRY_CONVERT(VARCHAR(20), P.PaymentDate, 107) strPaymentDate2,
TRY_CONVERT(VARCHAR(10), SP.SubscriptionCost) strSubscriptionCost1,
TRY_CONVERT(VARCHAR(10), SP.SubscriptionCost, 1) strSubscriptionCost2,
TRY_CONVERT(DATE, 'Invalid Data String') AS NullOnFailure
FROM Payment P
JOIN SubscriptionPlan SP ON P.PlanID = SP.PlanID;
GO


USE master
GO

---39.Example of Merge

CREATE TABLE #StagingGenres (
GenreID INT NOT NULL,
GenreName VARCHAR(20) NOT NULL
)

INSERT INTO #StagingGenres (GenreID, GenreName)
VALUES
(1, 'Action_Adventure'), 
(2, 'Comedy'),
(12, 'Family'),        
(10, 'Kids_Family')

MERGE INTO Genre AS Target
USING #StagingGenres AS Source
ON (Target.GenreID = Source.GenreID)

WHEN MATCHED THEN
UPDATE SET
Target.GenreName = Source.GenreName

WHEN NOT MATCHED BY TARGET THEN
INSERT (GenreID, GenreName)
VALUES (Source.GenreID, Source.GenreName);

----justification

SELECT * FROM Genre ORDER BY GenreID



