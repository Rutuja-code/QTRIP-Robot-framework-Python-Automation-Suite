*** Settings ***
Documentation    Safe security checks for client-side validation and response headers.
Library          ${CURDIR}/../resources/security_checks.py    WITH NAME    SecurityChecks
Library          Collections
Resource         ../resources/common.resource
Resource         ../resources/pages/auth_page.resource

*** Test Cases ***
Reject Markup-Like Email Without Submitting It
    [Documentation]    Checks browser validation only; the probe is not submitted to the site.
    [Tags]    security    xss    input-validation
    [Setup]    Start Browser
    [Teardown]    Stop Browser
    Open Login Page
    Input Text    ${EMAIL_FIELD}    <script>alert(1)</script>@example.com
    ${is_valid}=    Execute Javascript
    ...    return document.querySelector('input[placeholder="name@example.com"]').checkValidity()
    Should Be Equal    ${is_valid}    ${False}

Reject SQL-Like Email Without Submitting It
    [Documentation]    Checks browser validation only; the probe is not submitted to the site.
    [Tags]    security    sql-injection    input-validation
    [Setup]    Start Browser
    [Teardown]    Stop Browser
    Open Login Page
    Input Text    ${EMAIL_FIELD}    ' OR '1'='1
    ${is_valid}=    Execute Javascript
    ...    return document.querySelector('input[placeholder="name@example.com"]').checkValidity()
    Should Be Equal    ${is_valid}    ${False}

Login Response Includes Content Security Policy
    [Tags]    security    headers
    ${headers}=    SecurityChecks.Get Security Headers    ${BASE_URL}${LOGIN_PATH}
    Dictionary Should Contain Key    ${headers}    content-security-policy

Login Response Includes MIME Sniffing Protection
    [Tags]    security    headers
    ${headers}=    SecurityChecks.Get Security Headers    ${BASE_URL}${LOGIN_PATH}
    Dictionary Should Contain Key    ${headers}    x-content-type-options
    Should Be Equal As Strings    ${headers}[x-content-type-options]    nosniff

Login Response Includes Transport Security
    [Tags]    security    headers
    ${headers}=    SecurityChecks.Get Security Headers    ${BASE_URL}${LOGIN_PATH}
    Dictionary Should Contain Key    ${headers}    strict-transport-security

Login Response Restricts Referrer Information
    [Tags]    security    headers
    ${headers}=    SecurityChecks.Get Security Headers    ${BASE_URL}${LOGIN_PATH}
    Dictionary Should Contain Key    ${headers}    referrer-policy

IDOR Authorization Coverage Requires Application Test Data
    [Documentation]    Add an authorized route and two controlled users/records before enabling this check.
    [Tags]    security    idor
    Skip    Pending a documented protected resource route and two controlled test accounts.
