*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${BASE_URL}    https://qtripdynamic-qa-frontend.vercel.app
${BROWSER}     chrome

*** Keywords ***
Create Unique Test Credentials
    ${suffix}=    Generate Random String    10    [LOWER][NUMBERS]
    Set Suite Variable    \${TEST_EMAIL}       qtrip.robot.${suffix}@example.com
    Set Suite Variable    \${TEST_PASSWORD}    RobotPass123!

Start Browser
    Open Browser    ${BASE_URL}    ${BROWSER}
    Set Selenium Implicit Wait    2s
    Maximize Browser Window

Stop Browser
    Close All Browsers
