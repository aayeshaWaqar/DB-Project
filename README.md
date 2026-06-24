// Hotel Management System - Advanced Database Project
//A complete relational database system for managing hotel operations, including room bookings,
// guest details, billing, employee roles, and advanced features like overlap prevention and automatic bill calculation.

//Project Overview

This project implements a Hotel Management System using Oracle SQL & PL/SQL.  
Key highlights:
- Conceptual design with ER Diagram
- Relational schema construction using top-down and bottom-up approaches
- Full normalization up to 3NF
- Handling of 1:1, 1:M, and M:N relationships via associative tables
- Advanced database objects: Views, Functions, Stored Procedures, Triggers
- Custom reports for occupancy, revenue, unpaid bills, etc.

// Features

- Core Entities: Rooms, Room Types, Bookings, Guests, Bills, Employees, Roles
- Many-to-Many Relationships: Booking ↔ Guest, Employee ↔ Role (using associative tables)
- Data Integrity: Primary keys, Foreign keys, Constraints, Default values
- Advanced SQL Components:
  - Reports (Guest summary, Current occupancy, Revenue per guest, Employee salary breakdown, Unpaid bills)
  - Views
  - Functions (e.g., calculate total bill, get full guest name)
  - Stored Procedures (e.g., add new booking, update room charges)
  - Triggers (prevent overlapping bookings for same room, auto-update bill totals)

// Database Schema

// Main Tables
- ROOM (RoomNo PK, RoomType FK, Occupancy)
- ROOMTYPE (RoomType PK, RoomPrice, DefaultRoomPrice, RoomDesc)
- BOOKING (BookingID PK, RoomNo FK, BookingDate, ArrivalDate, DepartureDate, NumAdults, NumChildren, ...)
- GUEST (GuestID PK, FirstName, LastName, DOB, PhoneNo, Email, PassportNo, ...)
- BILL (InvoiceNo PK, BookingID FK, GuestID FK, RoomCharge, RestaurantCharges, PaymentDate, ...)
- EMPLOYEE (EmployeeID PK, RoleID FK, FirstName, Salary, ...)
- ROLE (RoleID PK, RoleTitle, RoleDesc)

// Associative Tables
- BOOKING_GUEST (BookingID FK + GuestID FK → Composite PK)
- EMPLOYEE_ROLE (EmployeeID FK + RoleID FK → Composite PK)

// Normalization Journey
- 1NF → Atomic values, no repeating groups
- 2NF → Removed partial dependencies (e.g., RoomType details separated)
- 3NF → Removed transitive dependencies (e.g., many-to-many for bookings & guests)

(Full ERD and detailed schema in the project report PDF)

// Technologies Used

- Oracle Database (compatible with 11g and later versions)
- Oracle SQL Developer (for development and testing)
- PL/SQL for procedures, functions, and triggers

// Repository Structure

Hotel_Management_System/
├── tables.sql                # All CREATE TABLE statements (schema creation)
├── views.sql                 # Views definitions
├── functions.sql             # PL/SQL functions (e.g., total bill calculation, guest full name)
├── procedures.sql            # Stored procedures (e.g., add new booking, update charges)
├── triggers.sql              # Triggers (e.g., prevent overlapping bookings, auto-update bill)
├── queries.sql               # Reports & SELECT queries (guest summary, occupancy, revenue, etc.)
├── README.md                 # This file
└── DATABASE_PROJECT[2].pdf   # Full project report with screenshots, ERD, and details

// How to Run / Test the Project

1. Quick & Free (No Installation Needed)  
   Go to: https://livesql.oracle.com  
   - Sign in (free Oracle account)  
   - Create new script  
   - Paste code from 'tables.sql' first → Run  
   - Then run 'views.sql', 'triggers.sql', 'functions.sql', 'procedures.sql', etc.

2. Using Oracle SQL Developer 
   - Install Oracle SQL Developer (free)  
   - Connect to any Oracle instance (Live SQL, Oracle Cloud Free Tier, or local XE)  
   - File → Open → Select .sql files → Run Script (F5)

3. Oracle Cloud Free Tier (Permanent Demo)
   - Sign up at: https://www.oracle.com/cloud/free/  
   - Create Autonomous Database → Get connection details → Connect via SQL Developer

Note: Code is Oracle 11g compatible and runs unchanged on 19c/21c/23c.

// Screenshots / Demo

- ER Diagram  
- Table creation output  
- Sample report results

Full details and screenshots → [Project_Report.pdf](docs/Project_Report.pdf)

// Acknowledgments

Submitted as part of Database course at Punjab University College of Information Technology (PUCIT).

Feel free to fork, star or use as reference!

