*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${BASE_URL}    https://qtripdynamic-qa-frontend.vercel.app
${BROWSER}     chrome
${CHROME_OPTIONS}    %{CHROME_OPTIONS=}

*** Keywords ***
Create Unique Test Credentials
    ${suffix}=    Generate Random String    10    [LOWER][NUMBERS]
    ${password}=    Generate Random String    12    [LOWER][NUMBERS]
    Set Suite Variable    \${TEST_EMAIL}       qtrip.robot.${suffix}@example.com
    Set Suite Variable    \${TEST_PASSWORD}    ${password}Aa1!

Start Browser
    IF    $CHROME_OPTIONS
        Open Browser    ${BASE_URL}    ${BROWSER}    options=${CHROME_OPTIONS}
    ELSE
        Open Browser    ${BASE_URL}    ${BROWSER}
    END
    Set Selenium Implicit Wait    2s
    IF    $CHROME_OPTIONS
        Set Window Size    1920    1080
    ELSE
        Maximize Browser Window
    END

Stop Browser
    Close All Browsers
