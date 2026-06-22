*** Settings ***

Library    SeleniumLibrary
Library    DataDriver    ../../TestData/LoginData.xlsx    debug=True

Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Keywords/LoginKeywords.robot

Test Template    Login With Valid Data

Test Teardown    Run Keyword If Test Failed    Take Screenshot On Failure


*** Test Cases ***
Login With Excel Data
    ${TXT_EMAIL}    ${TXT_PASSWORD}

*** Keywords ***

Login With Valid Data
    [Tags]    sanity    regression

    [Arguments]    ${user}    ${pwd}
    Open Application
    Click on MyAccount Tab
    Click on Login Tab
    Enter EmailAddress    ${user}
    Enter Password    ${pwd}
    Click Login Button
    Sleep    3 seconds
    Verify Successful Login
    Close Application