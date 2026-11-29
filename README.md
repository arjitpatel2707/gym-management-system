# IronPulse — Gym Management System

BCA minor project built with HTML5, CSS3, JavaScript, PHP and MySQL.

## Features
- Admin and member sign-in with role-based sessions
- Admin dashboard with member, active membership, trainer and revenue summaries
- Member create, edit, search and delete
- Membership plan and trainer management
- Payment recording and transaction history
- Daily attendance check-in
- Membership expiry and monthly collection reports
- Member portal showing their plan, payments and attendance

## Technology
HTML5 · CSS3 · JavaScript · PHP (PDO) · MySQL/MariaDB · XAMPP

## Get the source files
The application archive is stored as five ordered Base64 transport parts in this repository. Reconstruct and extract it by running:

```bash
bash build-source.sh
```

The script creates `gym-management-system-app.tar.xz` and extracts the PHP application, assets and SQL database folder into the repository root.

## Local setup (XAMPP)
1. Install XAMPP and start Apache and MySQL.
2. Copy the extracted project into `htdocs/gym-management-system` (or rename the extracted folder accordingly).
3. Open phpMyAdmin at `http://localhost/phpmyadmin`.
4. Import `database/gym_management.sql`.
5. Review `config/database.php` and set your local MySQL host, database, username and password.
6. Visit `http://localhost/gym-management-system/`.

## Demo accounts
- Admin: `admin` / `admin123`
- Member: `aarav` / `member123`

Change demo credentials before deploying anywhere public. The sample data is for demonstration only.

## College submission material
- `docs/PROJECT_REPORT.md` — project report text
- `docs/VIVA_QUESTIONS.md` — viva questions and answers
- Formatted report (DOCX/PDF) and presentation (PPTX) are provided as separate downloadable deliverables alongside this repository.

## Important
This is an academic local prototype, not a production-ready commercial service. It does not yet implement CSRF protection, login throttling, password reset, online payment processing, email/SMS notifications or an audit log. Do not expose a live public instance with demo credentials. For production use add security hardening, HTTPS, backups, monitoring and proper account provisioning.

## Author
BCA Minor Project — Gym Management System
