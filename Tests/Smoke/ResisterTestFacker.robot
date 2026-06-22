*** Settings ***

Library    SeleniumLibrary
Library    ../../Resources/Libraries/FakerLibrary.py
Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Pages/RegisterPage.robot

Test Teardown    Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***

Verify User Register functionality

    ${firstName}=    Get First Name
    ${lastName}=     Get Last Name
    ${emailTxt}=     Get Email
    ${telephone}=    Get Phone Number
    ${passwordTxt}=  Get Password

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
    Close Application