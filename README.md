# Dormitory-Manager
DORMITORY MANAGER — JavaScript edition
1. Install Node.js (LTS) and XAMPP. Start Apache and MySQL in XAMPP.
2. Import database.sql at http://localhost/phpmyadmin (creates dormitory_db and 10 tenants).
3. Open a terminal in this folder. Run npm install, then npm start.
4. Open http://localhost:3000.
Admin: admin@dorm.test / Admin123!
Tenant: ana@example.com / Tenant123! (all demo tenants share this password).
No PHP source code is used. Apache is only needed for phpMyAdmin.
Billing is generated on rent-list access or the Generate button, not by a background scheduler. Deleted current-month rent records will be regenerated on next access. Existing database records are preserved on import.
Optional email: set SMTP_HOST, SMTP_PORT, SMTP_USER, SMTP_PASS and SMTP_FROM environment variables before npm start. Replace fictional tenant emails before sending. Remind button sends manually; no scheduled email. Never commit credentials.
Demo only: shared tenant password and in-memory sessions are not suitable for production. Use individual hashed passwords, persistent sessions, CSRF protection and HTTPS for deployment. DB defaults to local root with no password; override DB_HOST, DB_PORT, DB_USER, DB_PASSWORD if needed.

Simplified edition: all backend routes are in server.js; all browser JavaScript is in public/script.js.
