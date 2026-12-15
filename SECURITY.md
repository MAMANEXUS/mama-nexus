# Security checklist

- Serve only over HTTPS/TLS and enable HSTS at the trusted edge.
- Set APP_ORIGIN to the exact canonical origin; never use a wildcard.
- Generate a unique random SESSION_SECRET of at least 32 bytes and define a rotation procedure.
- Use PostgreSQL TLS, a least-privilege database role, a private network, encrypted backups and restore tests.
- Enable TRUST_PROXY only when deployed behind a known trusted proxy.
- Create the initial owner once; remove ADMIN_EMAIL and ADMIN_PASSWORD after bootstrap.
- Require MFA/WebAuthn for administrators before broad access.
- Add password reset with expiring single-use tokens, account alerts and recovery policy.
- Run dependency and secret scanning, SAST, DAST and an independent penetration test.
- Define incident response, log retention, privacy and data-deletion workflows.
- Use a hosted PCI-compliant payment provider; never collect or store card numbers or CVV.
- Review Angola-specific tax, customs, consumer, data-protection and import obligations.

Public users may submit validated quote requests. Administrators use PostgreSQL sessions, role checks, CSRF and same-origin checks, login throttling and audit events. This baseline is not a certification or guarantee of perfect security. MFA, recovery, monitoring, independent review and operational controls remain launch blockers.
