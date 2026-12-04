*** Settings ***
Documentation    Registration and authentication smoke tests for QTrip.
Resource         ../resources/common.resource
Resource         ../resources/pages/auth_page.resource
Suite Setup      Create Unique Test Credentials
Test Setup       Start Browser
Test Teardown    Stop Browser

*** Test Cases ***
Register New User
    [Documentation]    Registers a unique account and verifies the success response.
    Open Registration Page
    Register With Credentials    ${TEST_EMAIL}    ${TEST_PASSWORD}
    ${alert_text}=    Handle Alert    ACCEPT    timeout=10s
    Should Be Equal    ${alert_text}    Registered Successfully
    ${location}=    Get Location
    Should Contain    ${location}    ${LOGIN_PATH}

Login With Valid Credentials
    [Documentation]    Logs in with the account created by the registration test.
    Open Login Page
    Login With Credentials    ${TEST_EMAIL}    ${TEST_PASSWORD}
    ${alert_text}=    Handle Alert    ACCEPT    timeout=10s
    Should Be Equal    ${alert_text}    Login Successfully
    ${location}=    Get Location
    Should Not Contain    ${location}    ${LOGIN_PATH}

Login With Invalid Credentials
    [Documentation]    Confirms an unknown email is rejected with the expected message.
    Open Login Page
    Login With Credentials    qtrip.robot.unknown@example.com    WrongPassword123!
    ${alert_text}=    Handle Alert    ACCEPT    timeout=10s
    Should Be Equal    ${alert_text}    Failed - email does not exist
