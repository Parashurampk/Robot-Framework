*** Settings ***

Library    SeleniumLibrary
Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Pages/BrowserNavigationPage.robot
Test Teardown    Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***
Verify Browser Navigation
    Open Application
    Open Home Page
    Click On My Account Tab
    Navigate To Login Page
    Navigate Back
    Navigate Forward
    Refresh Current Page
    ${url}=    Get Current URL
    Log To Console    Current URL: ${url}
    ${title}=    Get Page Title
    Log To Console    Page Title: ${title}
    Close Application