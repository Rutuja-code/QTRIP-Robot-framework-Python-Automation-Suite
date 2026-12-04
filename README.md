# QTrip Robot Framework Automation Suite

Browser-based automation for the QTrip QA website:
`https://qtripdynamic-qa-frontend.vercel.app`.

The project uses Robot Framework, SeleniumLibrary, and reusable Robot
resources organized with a Page Object Model. It includes authentication
smoke tests, safe security checks, and a GitHub Actions workflow.

## What is covered

### Authentication smoke tests

The `tests/auth_tests.robot` suite registers a uniquely named test account,
logs in using that account, and verifies that an unknown account is rejected.
The valid-login test depends on the account created by the registration test,
so keep these test cases in declaration order and run the suite as a whole.
The tests also check that the authenticated page remains available after a
reload and that the browser URL does not expose password or token values.
The account email and password are generated for each test run.

### Security checks

The `tests/security_tests.robot` suite includes:

- Browser-side rejection of malformed, markup-like and SQL-like email inputs.
  These values are not submitted; this verifies client-side input validation,
  not server-side XSS or SQL-injection protection.
- Read-only checks for Content Security Policy, MIME-sniffing protection,
  HSTS, and Referrer Policy on the public login page.
- An IDOR test placeholder marked skipped. Meaningful IDOR testing needs a
  documented protected endpoint and two authorized, controlled accounts or
  records. It is intentionally not guessed or sent to the live site.

These are QA checks, not a penetration test or proof that the application is
free from vulnerabilities. Run them only against an environment you are
authorized to test.
In the current QA-site run, HSTS was present; CSP, `X-Content-Type-Options`,
and `Referrer-Policy` were not observed. The corresponding header tests report
those missing headers as failures until the application configures them.
See [SECURITY-REVIEW.md](SECURITY-REVIEW.md) for the AppSec review findings and
coverage limitations.

## Project layout

```text
resources/
  common.resource            Shared browser setup and unique test data
  pages/
    auth_page.resource       Login and registration locators/actions
  security_checks.py         Restricted, read-only security-header checker
tests/
  auth_tests.robot           Registration and login scenarios
  security_tests.robot       Input-validation and security-header checks
.github/
  workflows/
    robot-tests.yml          GitHub Actions CI workflow
requirements.txt             Python dependencies
```

### Framework design

- Robot Framework files describe the test cases and readable test steps.
- `resources/pages/auth_page.resource` keeps page locators and user actions
  separate from test scenarios.
- `resources/common.resource` shares browser lifecycle, base URL, and
  per-run test credentials.
- `resources/security_checks.py` supplies the Python keyword used for HTTP
  response-header assertions. It only permits HTTPS requests to the configured
  QTrip QA hostname and refuses redirects to other hosts.
- The authentication registration and valid-login cases share one account
  created at suite setup. Do not select either one in isolation unless the
  account setup is also performed.

## Requirements

- Python 3.8 or newer
- Google Chrome
- Network access to the QTrip QA site

Selenium Manager resolves a compatible ChromeDriver when the browser tests
start.

## Local setup and run

From the repository root, create a virtual environment and install the
dependencies:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

Run all authentication and security tests:

```powershell
robot --outputdir results tests
```

Run only the safe security checks:

```powershell
robot --include security --outputdir results tests
```

Robot Framework writes `results/output.xml`, `results/log.html`, and
`results/report.html`. These generated reports are ignored by Git.

## Continuous integration

The GitHub Actions workflow in `.github/workflows/robot-tests.yml` runs on
pushes, pull requests, or manual dispatch from the repository's **Actions**
tab. It provisions Python and Chrome on a GitHub-hosted Ubuntu runner, installs
the requirements, runs the test suites in headless mode, and uploads Robot
Framework and JUnit reports even if a test fails.

The runner needs network access to the QTrip QA site. Registration creates a
fresh uniquely named test account on each run. No GitHub secrets are required
for this public QA flow.
