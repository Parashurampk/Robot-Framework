*** Settings ***

Library    SeleniumLibrary
Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Keywords/LoginKeywords.robot
Test Teardown    Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***

Verify User Login With Valid Credentials

    Open Application
    Click on MyAccount Tab
    Click on Login Tab
    Login With Valid Credentials
    Sleep  3 seconds
    Verify Successful Login
    Close Application






