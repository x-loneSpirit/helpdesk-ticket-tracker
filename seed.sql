
USE HelpDesk;
GO

-- INSERT USERS
INSERT INTO Users (Name, Email, Role)
VALUES
('Alex Johnson', 'alex@helpdesk.com', 'Employee'),
('Sarah Williams', 'sarah@helpdesk.com', 'Employee'),
('Michael Brown', 'michael@helpdesk.com', 'Employee'),
('Emma Davis', 'emma@helpdesk.com', 'Employee'),
('David Wilson', 'david@helpdesk.com', 'Technician'),
('James Miller', 'james@helpdesk.com', 'Technician'),
('Olivia Taylor', 'olivia@helpdesk.com', 'Technician'),
('Daniel Thomas', 'daniel@helpdesk.com', 'Technician');
GO

-- INSERT CATEGORIES
INSERT INTO Categories (CategoryName)
VALUES
('Hardware'),
('Software'),
('Network'),
('Account Access');
GO

-- INSERT TICKETS
INSERT INTO Tickets
(Title, Description, CategoryID, SubmittedBy,
 AssignedTo, Priority, Status, CreatedDate, ClosedDate)
VALUES

('Laptop not starting',
 'Laptop does not power on.',
 1, 1, 5, 'High', 'Open',
 DATEADD(DAY,-2,SYSDATETIME()), NULL),

('Printer not responding',
 'Office printer is not responding.',
 1, 2, 6, 'Medium', 'In Progress',
 DATEADD(DAY,-4,SYSDATETIME()), NULL),

('Wi-Fi connection issue',
 'Unable to connect to office Wi-Fi.',
 3, 3, 7, 'High', 'Closed',
 DATEADD(DAY,-10,SYSDATETIME()),
 DATEADD(DAY,-8,SYSDATETIME())),

('Password reset',
 'Unable to log into company account.',
 4, 4, 8, 'Low', 'Closed',
 DATEADD(DAY,-7,SYSDATETIME()),
 DATEADD(DAY,-6,SYSDATETIME())),

('Microsoft Excel crashing',
 'Excel crashes when opening large files.',
 2, 1, 6, 'Medium', 'In Progress',
 DATEADD(DAY,-3,SYSDATETIME()), NULL),

('Monitor flickering',
 'External monitor randomly flickers.',
 1, 2, NULL, 'Medium', 'Open',
 DATEADD(DAY,-1,SYSDATETIME()), NULL),

('VPN not connecting',
 'Remote VPN connection fails.',
 3, 3, 7, 'Critical', 'In Progress',
 DATEADD(DAY,-5,SYSDATETIME()), NULL),

('Account locked',
 'Company account is locked.',
 4, 4, 8, 'High', 'Closed',
 DATEADD(DAY,-12,SYSDATETIME()),
 DATEADD(DAY,-11,SYSDATETIME())),

('Windows update error',
 'Windows update repeatedly fails.',
 2, 1, 5, 'Medium', 'Open',
 DATEADD(DAY,-2,SYSDATETIME()), NULL),

('Keyboard not working',
 'Several keyboard keys are unresponsive.',
 1, 2, 6, 'Low', 'Closed',
 DATEADD(DAY,-9,SYSDATETIME()),
 DATEADD(DAY,-7,SYSDATETIME())),

('Slow internet',
 'Internet connection is unusually slow.',
 3, 3, NULL, 'High', 'Open',
 DATEADD(DAY,-1,SYSDATETIME()), NULL),

('Software installation',
 'Need assistance installing approved software.',
 2, 4, 7, 'Medium', 'In Progress',
 DATEADD(DAY,-6,SYSDATETIME()), NULL),

('Email login failure',
 'Unable to access company email.',
 4, 1, 8, 'High', 'Closed',
 DATEADD(DAY,-14,SYSDATETIME()),
 DATEADD(DAY,-13,SYSDATETIME())),

('Broken USB port',
 'USB port does not recognize devices.',
 1, 2, 5, 'Medium', 'Open',
 DATEADD(DAY,-3,SYSDATETIME()), NULL),

('Application freezing',
 'Internal application freezes frequently.',
 2, 3, 6, 'Critical', 'In Progress',
 DATEADD(DAY,-4,SYSDATETIME()), NULL),

('Network drive unavailable',
 'Cannot access shared network drive.',
 3, 4, 7, 'High', 'Closed',
 DATEADD(DAY,-15,SYSDATETIME()),
 DATEADD(DAY,-12,SYSDATETIME())),

('Forgotten password',
 'Employee needs password assistance.',
 4, 1, NULL, 'Low', 'Open',
 DATEADD(DAY,-1,SYSDATETIME()), NULL),

('Laptop overheating',
 'Laptop becomes very hot during use.',
 1, 2, 5, 'High', 'In Progress',
 DATEADD(DAY,-5,SYSDATETIME()), NULL),

('Browser not opening',
 'Default browser fails to launch.',
 2, 3, 6, 'Medium', 'Closed',
 DATEADD(DAY,-11,SYSDATETIME()),
 DATEADD(DAY,-10,SYSDATETIME())),

('Intermittent Wi-Fi',
 'Wireless connection disconnects.',
 3, 4, NULL, 'Medium', 'Open',
 DATEADD(DAY,-2,SYSDATETIME()), NULL),

('Shared account access',
 'Cannot access shared company account.',
 4, 1, 8, 'High', 'In Progress',
 DATEADD(DAY,-3,SYSDATETIME()), NULL),

('Mouse malfunction',
 'Wireless mouse disconnects randomly.',
 1, 2, 5, 'Low', 'Closed',
 DATEADD(DAY,-8,SYSDATETIME()),
 DATEADD(DAY,-6,SYSDATETIME())),

('Outlook synchronization',
 'Emails are not synchronizing correctly.',
 2, 3, 7, 'High', 'Open',
 DATEADD(DAY,-2,SYSDATETIME()), NULL),

('Network printer offline',
 'Shared printer appears offline.',
 3, 4, 6, 'Medium', 'In Progress',
 DATEADD(DAY,-4,SYSDATETIME()), NULL),

('Permission denied',
 'Cannot access a required company folder.',
 4, 1, NULL, 'High', 'Open',
 DATEADD(DAY,-1,SYSDATETIME()), NULL);
GO
