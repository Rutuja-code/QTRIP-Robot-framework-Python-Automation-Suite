*** Settings ***
Documentation    Registration and authentication smoke tests for QTrip.
Resource         ../resources/common.resource
Resource         ../resources/pages/auth_page.resource
Suite Setup      Create Unique Test Credentials
Test Setup       Start Browser
Test Teardown    Stop Browser

*** Test Cases ***
Register New User
    [Documentation]    Registers a unique account and verifies the login form appears.
    Open Registration Page
    Register With Credentials    ${TEST_EMAIL}    ${TEST_PASSWORD}
    Wait Until Page Contains Element    ${LOGIN_BUTTON}    timeout=10s

Login With Valid Credentials
    [Documentation]    Logs in with the account created by the registration test.
    Open Login Page
    Login With Credentials    ${TEST_EMAIL}    ${TEST_PASSWORD}
    Wait Until Location Does Not Contain    ${LOGIN_PATH}    timeout=10s
    ${location}=    Get Location
    ${lowercase_location}=    Convert To Lower Case    ${location}
    Should Not Contain    ${lowercase_location}    ${LOGIN_PATH}
    Should Not Contain    ${lowercase_location}    password
    Should Not Contain    ${lowercase_location}    token
    Wait Until Page Contains Element    xpath=//*[normalize-space()="Logout"]    timeout=10s
    Reload Page
    Wait Until Location Does Not Contain    ${LOGIN_PATH}    timeout=10s
    Wait Until Page Contains Element    xpath=//*[normalize-space()="Logout"]    timeout=10s

Login With Invalid Credentials
    [Documentation]    Confirms an unknown email is rejected with the expected message.
    Open Login Page
    Login With Credentials    qtrip.robot.unknown@example.com    WrongPassword123!
    ${alert_text}=    Handle Alert    ACCEPT    timeout=10s
    Should Be Equal    ${alert_text}    Failed - email does not exist
