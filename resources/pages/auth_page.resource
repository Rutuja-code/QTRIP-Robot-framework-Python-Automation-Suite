*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${LOGIN_PATH}                 /pages/login/
${REGISTER_PATH}              /pages/register/
${EMAIL_FIELD}                css:input[placeholder="name@example.com"]
${LOGIN_PASSWORD_FIELD}       css:input[type="password"]
${REGISTER_PASSWORD_FIELD}    css:input[placeholder="Type to create account password"]
${CONFIRM_PASSWORD_FIELD}     xpath=(//input[@type="password"])[2]
${LOGIN_BUTTON}               xpath=//button[normalize-space()="Login to QTrip"]
${REGISTER_BUTTON}            xpath=//button[normalize-space()="Register Now"]

*** Keywords ***
Open Login Page
    Go To    ${BASE_URL}${LOGIN_PATH}
    Wait Until Page Contains Element    ${EMAIL_FIELD}    timeout=10s

Open Registration Page
    Go To    ${BASE_URL}${REGISTER_PATH}
    Wait Until Page Contains Element    ${EMAIL_FIELD}    timeout=10s

Login With Credentials
    [Arguments]    ${email}    ${password}
    Input Text    ${EMAIL_FIELD}    ${email}
    Input Password    ${LOGIN_PASSWORD_FIELD}    ${password}
    Click Button    ${LOGIN_BUTTON}

Register With Credentials
    [Arguments]    ${email}    ${password}
    Input Text    ${EMAIL_FIELD}    ${email}
    Input Password    ${REGISTER_PASSWORD_FIELD}    ${password}
    Input Password    ${CONFIRM_PASSWORD_FIELD}    ${password}
    Click Button    ${REGISTER_BUTTON}
