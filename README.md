# IT Help Desk Ticket Tracker

A database-backed web application for submitting, tracking, assigning, and reporting on IT support tickets. Built as a portfolio project for summer-student IT applications.

## Tech Stack

- ASP.NET Web Forms (C#)
- SQL Server (Express / LocalDB)
- ADO.NET with parameterised queries
- Bootstrap

## Features

- **Submit Ticket** — create a ticket with title, description, category, and priority
- **Ticket List** — view all tickets with category, submitter, assignee, priority, and status; filter by status and category
- **Ticket Detail** — view a ticket, change its status, assign it to a technician, and add comments; closing a ticket automatically records the closed date
- **Reports** — total / open / unassigned ticket counts, average days to close, and breakdowns by status, category, priority, and technician

## Database Design

Four tables in third normal form:

| Table | Purpose |
|---|---|
| Users | Employees who submit tickets and technicians who resolve them (Role column) |
| Categories | Lookup table: Hardware, Software, Network, Account Access |
| Tickets | Title, description, category, submitter, assignee (nullable), priority, status, created/closed dates |
| Comments | Discussion thread on each ticket |

A ticket has exactly one submitter and zero or one assignee, so Tickets references Users twice. `ClosedDate` stays NULL until a ticket is closed.

![ER Diagram](docs/er-diagram.png)

## Screenshots

### Submit Ticket

![Submit Ticket](docs/submit-ticket.png)
### Ticket List

![Ticket List](docs/ticket-list.png)
### Ticket Detail

![Ticket Detail](docs/ticket-detail.png)
### Reports

![Reports](docs/reports.png)

## How to Run Locally

1. Install SQL Server Express (or LocalDB) and SQL Server Management Studio (SSMS).
2. In SSMS, create a database named `HelpDesk`.
3. Run `schema.sql` to create the tables, then `seed.sql` to load sample users, categories, tickets, and comments.
4. Open the solution in Visual Studio.
5. In `Web.config`, update the `HelpDesk` connection string to your SQL Server instance, for example:

   ```xml
   <connectionStrings>
     <add name="HelpDesk"
          connectionString="Data Source=.\SQLEXPRESS;Initial Catalog=HelpDesk;Integrated Security=True;TrustServerCertificate=True"
          providerName="System.Data.SqlClient" />
   </connectionStrings>
   ```

6. Press F5 to run with IIS Express.

## SQL Highlights

Reporting queries are in `queries.sql`, including:

- Ticket list with JOINs to categories, submitter, and assignee (LEFT JOIN so unassigned tickets still appear)
- GROUP BY counts by status, category, and priority
- Tickets per technician, including technicians with zero assigned tickets
- Average days to close using DATEDIFF

## Known Limitations / Future Improvements

- No login yet: new tickets and comments are recorded under a fixed demo user. Next step is authentication with role-based access (Employee vs Technician).
- Add search by keyword and sorting on the ticket list.
- Add email notifications when a ticket is assigned or updated.
- Move data access into a repository layer and add unit tests.

## What I Learned

- Designing a normalised schema with foreign keys and nullable relationships
- Writing parameterised ADO.NET queries to prevent SQL injection
- Debugging connection-string and SQL Server instance configuration
- Using Git and GitHub with a .gitignore for Visual Studio projects
