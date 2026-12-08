@'
# Requirements: Library Management System (Campus Library)

## Overview
A web system for a campus library, used only by college students, staff and faculty.
Built with Spring Boot (backend), React (frontend) and MySQL (database).

## Roles
Each user has exactly one role.
- Admin: manages Librarian and Admin accounts, system settings and reports.
- Librarian: creates member accounts, manages books and copies, issues and returns books, handles fines.
- Member: searches the catalog and sees their own loans and fines. A member has a type: Student, Faculty or Staff.

## Features (version 1)
1. Accounts
    - A Librarian creates Member accounts, entering the college ID and member type.
    - An Admin creates Librarian and Admin accounts. The first Admin is created when the system is first set up.
    - Everyone logs in and out. What a user can do depends on their role.
2. Catalog
    - Add, edit and retire books, with authors and categories.
    - A book can have several physical copies. Each copy can be added, edited or retired.
    - Books and copies that have loan history are retired, never deleted.
    - A Librarian can mark a copy as lost or damaged. Such a copy cannot be issued.
3. Search
    - By title, author, category or ISBN.
4. Borrowing
    - A Librarian issues a copy to a member and records the return.
    - A member can have a loan renewed once.
5. Fines
    - An overdue loan creates a fine per day.
    - A Librarian records when a fine is paid.
6. Reports (Admin and Librarian only)
    - Overdue loans.
    - Most borrowed books.

## Business rules
- Loan period: 14 days.
- Maximum 3 active loans per member.
- Renewal: 1 per loan, for 7 extra days. Not allowed if the loan is already overdue.
- Fine: Rs 2 per overdue day, capped at Rs 100 per loan.
- A member with 3 or more unpaid fines cannot borrow.
- Same limits for all member types (Student, Faculty, Staff).
- A copy can be on loan to only one member at a time.
- Retired, lost or damaged copies cannot be issued.

## Out of scope (version 1)
- Reservations
- Self-registration by members
- Email or SMS notifications
- Online payments
- Replacement fees for lost or damaged copies
- Barcode scanning
- Multiple library branches
  '@ | Set-Content docs\requirements.md -Encoding UTF8