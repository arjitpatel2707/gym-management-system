# Gym Management System — Viva Questions and Answers

1. **What is your project?**  
   It is a web-based system for managing gym members, plans, trainers, payments and daily attendance.

2. **Why did you choose this project?**  
   Gym administration involves repeated record-management tasks. A central system makes the records easier to update, search and report.

3. **Which technologies are used?**  
   HTML5, CSS3, JavaScript, PHP, MySQL and XAMPP.

4. **What is the role of HTML?**  
   HTML defines the structure of pages, such as forms, navigation, tables and content sections.

5. **What is the role of CSS?**  
   CSS controls colours, spacing, typography, layout and responsiveness.

6. **Why is JavaScript used?**  
   It adds client-side interactions such as table searching, confirmation prompts and browser-side form validation.

7. **What is PHP?**  
   PHP is a server-side scripting language used to process requests, validate form data, manage sessions and interact with the database.

8. **What is MySQL?**  
   MySQL is a relational database management system that stores structured data in related tables.

9. **What is XAMPP?**  
   XAMPP is a local development package that includes Apache, PHP and a database server such as MariaDB.

10. **What is a primary key?**  
    A primary key uniquely identifies each row in a table. For example, `members.id`.

11. **What is a foreign key?**  
    A foreign key references a key in another table and helps preserve referential integrity. For example, `members.plan_id` references `membership_plans.id`.

12. **What is CRUD?**  
    CRUD means Create, Read, Update and Delete. The member module implements these core operations.

13. **What is PDO?**  
    PDO is PHP Data Objects, a database access layer that supports prepared statements and multiple database drivers.

14. **Why are prepared statements important?**  
    They separate SQL code from user-supplied values and help reduce SQL injection risk.

15. **What is password hashing?**  
    Hashing stores a one-way representation of a password instead of storing the original password in plain text. PHP's `password_hash` and `password_verify` are used.

16. **What is a session?**  
    A session stores server-side state across requests, such as the authenticated user ID and role.

17. **Why are there two user roles?**  
    Admins manage gym operations, while members have limited access to their own profile and history.

18. **What is an ER relationship in this project?**  
    One plan can relate to many members; one trainer can relate to many members; one member can relate to many payment and attendance records.

19. **How is membership expiry calculated?**  
    When a plan is assigned and no end date is entered, the application adds the plan duration in months to the membership start date.

20. **How is duplicate attendance prevented?**  
    A unique key on the combination of member ID and attendance date prevents a second row for the same member on the same day.

21. **What is the purpose of the reports module?**  
    It summarises member counts, active and expired memberships, total collections and monthly payment totals.

22. **What happens if the database connection fails?**  
    The application displays a connection guidance message. The developer should check that MySQL is running and the database credentials are correct.

23. **What are the current limitations?**  
    The prototype does not implement a payment gateway, SMS/email alerts, password reset, CSRF protection, login throttling or audit logging.

24. **What security improvements would you make?**  
    Add CSRF tokens, rate limiting, strict server-side validation, least-privilege database credentials, HTTPS, secure cookie settings and audit logs.

25. **What future features could be added?**  
    QR attendance, workout schedules, diet plans, trainer calendars, online payments, automated expiry notifications and multi-branch support.

## Demonstration checklist
- Sign in as the administrator.
- Show dashboard totals and expiry information.
- Add or edit a member.
- Show membership plans and trainer assignments.
- Record a payment and show the transaction history.
- Mark attendance and show the daily register.
- Open reports and demonstrate print.
- Sign out, log in as the demo member and show the member portal.

**Important:** Be ready to explain the actual code and the test results you observed. Do not claim that a feature or test passed unless you have run it yourself.
