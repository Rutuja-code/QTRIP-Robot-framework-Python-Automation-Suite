# QTrip Robot Framework UI Tests

This project uses Robot Framework, SeleniumLibrary, and a Page Object Model
resource to automate three QTrip authentication scenarios:

1. Register a new user.
2. Log in with that user's valid credentials.
3. Attempt to log in with an unknown email address.

## Requirements

- Python 3.8 or newer
- Google Chrome
- A network connection to the QTrip QA site

Selenium Manager (included with Selenium) resolves the ChromeDriver version
when the suite starts.

## Setup

From this folder, create and activate a virtual environment, then install the
dependencies:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

## Run

```powershell
robot --outputdir results tests
```

The suite creates a randomly named account for the registration and valid-login
tests. The test cases run in declaration order because the valid-login test
uses the account created by the first test. The invalid-login test uses a
separate, fixed unknown email.

Page locators and user actions live in
[`resources/pages/auth_page.resource`](resources/pages/auth_page.resource);
shared browser settings and test-data setup live in
[`resources/common.resource`](resources/common.resource).
