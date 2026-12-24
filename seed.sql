-- Help Desk Ticket Tracker - seed data
-- Run in SSMS connected to .\SQLEXPRESS01, database HelpDesk
-- Safe to run once. Categories/Users check for duplicates by name/email.
-- Tickets are only inserted if fewer than 10 tickets exist, to avoid duplicates on re-run.

USE HelpDesk;
GO

-- Categories
INSERT INTO Categories (CategoryName)
SELECT v.CategoryName
FROM (VALUES ('Hardware'), ('Software'), ('Network'), ('Account Access')) AS v(CategoryName)
WHERE NOT EXISTS (SELECT 1 FROM Categories c WHERE c.CategoryName = v.CategoryName);
GO

-- Users
INSERT INTO Users (Name, Email, Role)
SELECT v.Name, v.Email, v.Role
FROM (VALUES
    ('Alex Employee',   'alex.employee@example.com',   'Employee'),
    ('Priya Employee',  'priya.employee@example.com',  'Employee'),
    ('Jordan Employee', 'jordan.employee@example.com', 'Employee'),
    ('Sam Technician',  'sam.technician@example.com',  'Technician'),
    ('Taylor Technician','taylor.technician@example.com','Technician'),
    ('Morgan Technician','morgan.technician@example.com','Technician')
) AS v(Name, Email, Role)
WHERE NOT EXISTS (SELECT 1 FROM Users u WHERE u.Email = v.Email);
GO

-- Tickets (only if database is still mostly empty)
IF (SELECT COUNT(*) FROM Tickets) < 10
BEGIN
    DECLARE @Alex INT   = (SELECT UserID FROM Users WHERE Email='alex.employee@example.com');
    DECLARE @Priya INT  = (SELECT UserID FROM Users WHERE Email='priya.employee@example.com');
    DECLARE @Jordan INT = (SELECT UserID FROM Users WHERE Email='jordan.employee@example.com');
    DECLARE @Sam INT    = (SELECT UserID FROM Users WHERE Email='sam.technician@example.com');
    DECLARE @Taylor INT = (SELECT UserID FROM Users WHERE Email='taylor.technician@example.com');
    DECLARE @Morgan INT = (SELECT UserID FROM Users WHERE Email='morgan.technician@example.com');

    DECLARE @Hardware INT = (SELECT CategoryID FROM Categories WHERE CategoryName='Hardware');
    DECLARE @Software INT = (SELECT CategoryID FROM Categories WHERE CategoryName='Software');
    DECLARE @Network INT  = (SELECT CategoryID FROM Categories WHERE CategoryName='Network');
    DECLARE @Account INT  = (SELECT CategoryID FROM Categories WHERE CategoryName='Account Access');

    INSERT INTO Tickets (Title, Description, CategoryID, SubmittedBy, AssignedTo, Priority, Status, CreatedDate, ClosedDate) VALUES
    ('Computer not starting', 'Desktop shows no power when pressing the power button.', @Hardware, @Alex, @Sam, 'High', 'In Progress', DATEADD(day,-6,GETDATE()), NULL),
    ('Laptop screen flickering', 'External monitor flickers when docked.', @Hardware, @Priya, NULL, 'Medium', 'Open', DATEADD(day,-1,GETDATE()), NULL),
    ('Keyboard keys not working', 'Several keys stopped responding after a spill.', @Hardware, @Jordan, @Taylor, 'Medium', 'Closed', DATEADD(day,-10,GETDATE()), DATEADD(day,-8,GETDATE())),
    ('Printer jam on floor 2', 'Shared printer repeatedly jams on A4 paper.', @Hardware, @Alex, NULL, 'Low', 'Open', DATEADD(day,-2,GETDATE()), NULL),
    ('Outlook keeps crashing', 'Outlook closes when opening large attachments.', @Software, @Priya, @Morgan, 'High', 'In Progress', DATEADD(day,-4,GETDATE()), NULL),
    ('Excel file will not open', 'Shared workbook gives a corruption error.', @Software, @Jordan, @Sam, 'Medium', 'Closed', DATEADD(day,-12,GETDATE()), DATEADD(day,-11,GETDATE())),
    ('VPN disconnects frequently', 'VPN drops every 20 minutes when working from home.', @Network, @Alex, @Taylor, 'High', 'In Progress', DATEADD(day,-3,GETDATE()), NULL),
    ('Wi-Fi dead zone in meeting room', 'No signal in the north meeting room.', @Network, @Priya, NULL, 'Medium', 'Open', DATEADD(day,-1,GETDATE()), NULL),
    ('Cannot access shared drive', 'Access denied opening the team shared folder.', @Account, @Jordan, @Morgan, 'High', 'Closed', DATEADD(day,-9,GETDATE()), DATEADD(day,-7,GETDATE())),
    ('Password reset request', 'Locked out after too many login attempts.', @Account, @Alex, @Sam, 'Low', 'Closed', DATEADD(day,-5,GETDATE()), DATEADD(day,-5,GETDATE())),
    ('New employee account setup', 'Create accounts and email for a new starter.', @Account, @Priya, @Taylor, 'Medium', 'In Progress', DATEADD(day,-2,GETDATE()), NULL),
    ('Teams microphone not detected', 'Headset works in other apps but not Teams.', @Software, @Jordan, NULL, 'Low', 'Open', DATEADD(day,0,GETDATE()), NULL),
    ('Slow computer performance', 'Laptop takes 10 minutes to boot.', @Hardware, @Priya, @Morgan, 'Medium', 'In Progress', DATEADD(day,-7,GETDATE()), NULL),
    ('Browser homepage changed', 'Browser opens an unknown search page.', @Software, @Alex, @Sam, 'Low', 'Closed', DATEADD(day,-14,GETDATE()), DATEADD(day,-13,GETDATE())),
    ('Network printer offline', 'Printer shows offline for the whole department.', @Network, @Jordan, NULL, 'High', 'Open', DATEADD(day,0,GETDATE()), NULL),
    ('Two-factor authentication issue', 'Authenticator codes are being rejected.', @Account, @Priya, @Morgan, 'Critical', 'In Progress', DATEADD(day,-1,GETDATE()), NULL),
    ('Monitor no signal', 'Second monitor stopped being detected.', @Hardware, @Jordan, @Taylor, 'Medium', 'Closed', DATEADD(day,-8,GETDATE()), DATEADD(day,-6,GETDATE())),
    ('Software install request', 'Requesting approval to install a PDF editor.', @Software, @Alex, NULL, 'Low', 'Open', DATEADD(day,-3,GETDATE()), NULL),
    ('Email not syncing on phone', 'Mobile email stopped syncing yesterday.', @Software, @Priya, @Sam, 'Medium', 'Closed', DATEADD(day,-6,GETDATE()), DATEADD(day,-4,GETDATE())),
    ('Internet very slow', 'Pages load slowly across the office.', @Network, @Alex, @Morgan, 'High', 'In Progress', DATEADD(day,-2,GETDATE()), NULL),
    ('Mouse double-clicking', 'Single clicks register as double clicks.', @Hardware, @Jordan, NULL, 'Low', 'Open', DATEADD(day,-4,GETDATE()), NULL),
    ('Access to finance system', 'Need access to the finance reporting tool.', @Account, @Priya, @Taylor, 'Medium', 'Closed', DATEADD(day,-11,GETDATE()), DATEADD(day,-9,GETDATE())),
    ('Blue screen error', 'Laptop blue-screened twice this week.', @Hardware, @Alex, @Sam, 'Critical', 'In Progress', DATEADD(day,-1,GETDATE()), NULL),
    ('Shared calendar permissions', 'Cannot edit the team shared calendar.', @Account, @Jordan, NULL, 'Low', 'Open', DATEADD(day,-2,GETDATE()), NULL),
    ('Update failed to install', 'Windows update fails with an error code.', @Software, @Priya, @Morgan, 'Medium', 'Closed', DATEADD(day,-13,GETDATE()), DATEADD(day,-10,GETDATE()));

    -- Comments on a few tickets (looked up by title)
    INSERT INTO Comments (TicketID, UserID, CommentText, CreatedDate)
    SELECT t.TicketID, @Sam, 'Checked power supply, testing a replacement cable.', DATEADD(day,-5,GETDATE())
    FROM Tickets t WHERE t.Title='Computer not starting';

    INSERT INTO Comments (TicketID, UserID, CommentText, CreatedDate)
    SELECT t.TicketID, @Morgan, 'Reinstalled Outlook profile, monitoring for crashes.', DATEADD(day,-3,GETDATE())
    FROM Tickets t WHERE t.Title='Outlook keeps crashing';

    INSERT INTO Comments (TicketID, UserID, CommentText, CreatedDate)
    SELECT t.TicketID, @Taylor, 'VPN logs show drops at the gateway, escalating.', DATEADD(day,-2,GETDATE())
    FROM Tickets t WHERE t.Title='VPN disconnects frequently';

    INSERT INTO Comments (TicketID, UserID, CommentText, CreatedDate)
    SELECT t.TicketID, @Alex, 'Still happening this morning, urgent for my shift.', DATEADD(day,-1,GETDATE())
    FROM Tickets t WHERE t.Title='Blue screen error';
END
GO

-- Verify
SELECT * FROM Categories;
SELECT * FROM Users;
SELECT Status, COUNT(*) AS TicketCount FROM Tickets GROUP BY Status;
SELECT c.CategoryName, COUNT(*) AS TicketCount
FROM Tickets t JOIN Categories c ON c.CategoryID = t.CategoryID
GROUP BY c.CategoryName;
GO
