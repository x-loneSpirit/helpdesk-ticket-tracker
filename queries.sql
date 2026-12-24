-- Help Desk Ticket Tracker - reporting queries
USE HelpDesk;
GO

-- All tickets with category, submitter, assignee
SELECT t.TicketID, t.Title, c.CategoryName, t.Priority, t.Status,
       submitter.Name AS SubmittedBy,
       ISNULL(assignee.Name, 'Unassigned') AS AssignedTo,
       t.CreatedDate, t.ClosedDate
FROM Tickets t
JOIN Categories c ON c.CategoryID = t.CategoryID
JOIN Users submitter ON submitter.UserID = t.SubmittedBy
LEFT JOIN Users assignee ON assignee.UserID = t.AssignedTo
ORDER BY t.CreatedDate DESC;

-- Count by status
SELECT Status, COUNT(*) AS TicketCount FROM Tickets GROUP BY Status;

-- Count by category
SELECT c.CategoryName, COUNT(t.TicketID) AS TicketCount
FROM Categories c LEFT JOIN Tickets t ON t.CategoryID = c.CategoryID
GROUP BY c.CategoryName;

-- Tickets per technician
SELECT u.Name AS Technician, COUNT(t.TicketID) AS AssignedTickets,
       SUM(CASE WHEN t.Status='Closed' THEN 1 ELSE 0 END) AS ClosedTickets
FROM Users u LEFT JOIN Tickets t ON t.AssignedTo = u.UserID
WHERE u.Role='Technician'
GROUP BY u.Name;

-- Unassigned tickets
SELECT * FROM Tickets WHERE AssignedTo IS NULL AND Status <> 'Closed';

-- Average days to close
SELECT AVG(CAST(DATEDIFF(day, CreatedDate, ClosedDate) AS FLOAT)) AS AvgDaysToClose
FROM Tickets WHERE ClosedDate IS NOT NULL;
