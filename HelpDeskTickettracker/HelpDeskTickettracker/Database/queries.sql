-- 1. All open tickets

SELECT
    T.TicketID,
    T.Title,
    C.CategoryName,
    U.Name AS SubmittedBy,
    Tech.Name AS AssignedTechnician,
    T.Priority,
    T.Status,
    T.CreatedDate

FROM Tickets T

INNER JOIN Categories C
    ON T.CategoryID = C.CategoryID

INNER JOIN Users U
    ON T.SubmittedBy = U.UserID

LEFT JOIN Users Tech
    ON T.AssignedTo = Tech.UserID

WHERE T.Status = 'Open'

ORDER BY T.CreatedDate DESC;


-- 2. Count of tickets by status
SELECT
    Status,
    COUNT(*) AS TotalTickets

FROM Tickets

GROUP BY Status;

-- 3. Count of tickets by category
SELECT
    C.CategoryName,
    COUNT(T.TicketID) AS TotalTickets

FROM Categories C

LEFT JOIN Tickets T
    ON C.CategoryID = T.CategoryID

GROUP BY C.CategoryName;



-- 4. Count of assigned tickets by technician
SELECT
    U.Name AS Technician,
    COUNT(T.TicketID) AS AssignedTickets

FROM Users U

LEFT JOIN Tickets T
    ON U.UserID = T.AssignedTo

WHERE U.Role = 'Technician'

GROUP BY U.Name;


-- 5. List of unassigned tickets
SELECT
    TicketID,
    Title,
    Priority,
    CreatedDate

FROM Tickets

WHERE AssignedTo IS NULL;

-- 6. Average time to close tickets (in days)
SELECT
    AVG(
        CAST(
            DATEDIFF(MINUTE, CreatedDate, ClosedDate)
            AS DECIMAL(12,2)
        ) / 1440.0
    ) AS AverageDaysToClose

FROM Tickets

WHERE Status = 'Closed'
AND ClosedDate IS NOT NULL;
