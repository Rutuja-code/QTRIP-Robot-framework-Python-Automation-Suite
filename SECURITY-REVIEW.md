# Security Review

## Scope and limitations

This review covers the Robot Framework automation repository and read-only
checks against the configured QTrip QA login page. It does not assess the
application source code, APIs beyond that page, production systems, or
deployment configuration. Missing test coverage is not by itself proof of a
vulnerability.

## Findings

| # | Severity | File / target | Lines | Finding | Confidence | Status |
|---|----------|---------------|-------|---------|------------|--------|
| 1 | MEDIUM | `.github/workflows/robot-tests.yml` | 30 | The Chrome setup action originally used a mutable `@v1` tag. The workflow now pins the action to the verified immutable commit `c785b87e244131f27c9f19c1a33e2ead956ab7ce`. | 8/10 | Fixed in commit `396852d` |
| 2 | MEDIUM | QTrip QA login response; assertions in `tests/security_tests.robot` | 31, 36, 47 | The read-only response-header check observed no Content-Security-Policy, `X-Content-Type-Options`, or `Referrer-Policy` header. HSTS was present. These are observed QA-target configuration gaps, not findings in application source code available in this repository. | 9/10 | Open; configure on the application/server |

No production credentials or tokens were found in the reviewed repository
files. Account credentials used by the automation are generated per run; the
fixed invalid-login values are dummy test inputs.

## Coverage and remaining work

- Authentication tests cover registration, valid and invalid login, URL
  exposure checks, and authenticated-page availability after a reload.
- Security input tests verify browser-side rejection of malformed email
  values without submitting them. They do not prove server-side XSS or SQL
  injection safety.
- IDOR testing is skipped until an authorized protected route and two
  controlled test accounts or records are provided.
- This suite does not assess token storage/cookie attributes, CSRF defenses,
  server-side authorization, or security headers on other routes.

## Latest local run

The authentication suite passed 3/3 tests. The security suite passed 3 tests,
failed 3 header assertions for the missing headers above, and skipped the IDOR
placeholder. This failure is intentional: it keeps the missing controls
visible until the QA application is updated.
