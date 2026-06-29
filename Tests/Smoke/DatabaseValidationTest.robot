*** Settings ***

Library    SeleniumLibrary
Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Pages/RegisterPage.robot
Resource    ../../Resources/Keywords/DatabaseKeywords.robot
Test Teardown    Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***

Verify User Resister functionality

    Open Application
    Click on MyAccount Tab
    Click on Resister Tab
    Enter First Name    ${firstName}
    Enter Last Name     ${lastName}
    Enter Email         ${emailTxt}
    Enter Telephone Number    ${telephone}
    Enter Password      ${passwordTxt}
    Enter RePassword    ${passwordTxt}
    Select NO Radio button
    Enable Policy checkBox
    Click the Continue Button
    Verify Success message
    Verify User Exists    admin@gmail.com
    Close Application