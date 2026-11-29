# IronPulse — Gym Management System

A BCA minor project built with HTML5, CSS3, JavaScript, PHP (PDO) and MySQL/MariaDB. The application is intended to run locally with XAMPP.

## Features

- Role-based administrator and member sign-in
- Admin dashboard with member, active-membership, trainer and monthly-revenue summaries
- Member create, view, update, delete and search
- Membership plan management
- Trainer directory and member-to-trainer assignment
- Payment entry and transaction history
- Daily attendance check-in
- Membership expiry alerts and summary reports
- Member portal for plan, payment and attendance information

## Files in this repository

- `gym-management-system-app.tar.xz` — directly downloadable application source, assets and SQL database script
- `docs/PROJECT_REPORT.md` — project report
- `docs/VIVA_QUESTIONS.md` — viva questions and answers

The formatted DOCX/PDF report and PPTX presentation were supplied as separate submission deliverables; the Markdown report and viva guide are versioned here.

## Requirements

- XAMPP with Apache and MySQL/MariaDB
- PHP 8.0+ with PDO MySQL enabled
- MySQL 5.7+ or MariaDB 10.4+
- A modern browser

## Setup on macOS (XAMPP)

1. Install XAMPP and start **Apache Web Server** and **MySQL Database**.
2. Create the application directory:

   ```bash
   mkdir -p /Applications/XAMPP/xamppfiles/htdocs/gym-management-system
   ```

3. Extract the downloaded archive into that directory:

   ```bash
   tar -xJf gym-management-system-app.tar.xz -C /Applications/XAMPP/xamppfiles/htdocs/gym-management-system
   ```

4. Import `database/gym_management.sql` using phpMyAdmin. If phpMyAdmin is unavailable, the XAMPP MySQL client can import it:

   ```bash
   /Applications/XAMPP/xamppfiles/bin/mysql -h 127.0.0.1 -u root < /Applications/XAMPP/xamppfiles/htdocs/gym-management-system/database/gym_management.sql
   ```

5. Check `config/database.php`. The default XAMPP settings are host `127.0.0.1`, database `gym_management`, user `root` and an empty password. Change them if your local MySQL credentials differ.
6. Open `http://localhost/gym-management-system/` in your browser.

## Setup on Windows (XAMPP)

1. Start Apache and MySQL from the XAMPP Control Panel.
2. Extract the archive into `C:/xampp/htdocs/gym-management-system` (7-Zip can extract `.tar.xz` files).
3. Import `database/gym_management.sql` using phpMyAdmin.
4. Check `config/database.php`, then open `http://localhost/gym-management-system/`.

## Demo accounts

- Administrator: `admin` / `admin123`
- Member: `aarav` / `member123`

These are demonstration credentials. Change them before any non-demo use and never deploy this sample database publicly with default credentials.

## Database tables

`users`, `members`, `membership_plans`, `trainers`, `payments` and `attendance`.

## Testing notes

The project has been launched locally with XAMPP. Admin sign-in, dashboard metrics, member listing, member creation and member editing were verified. PHP syntax checks passed for the application files. Payment-entry submission, attendance-entry submission and delete actions should still be exercised during a complete test run.

## Scope and security

This is an academic local prototype, not a production-ready commercial service. It does not yet include CSRF protection, login throttling, password reset, online payment processing, email/SMS notifications or an audit log. Before production use, add security hardening, HTTPS, backups, monitoring and proper account provisioning.

## Author

BCA Minor Project — Gym Management System
