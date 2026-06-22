*** Settings ***

Library    SeleniumLibrary
Variables    ../Variables/Locators.py

*** Keywords ***

Click on MyAccount Tab
    Click Element    ${LINK_MY_ACCOUNT}

Click on Login Tab
    Click Element    ${LINK_LOGIN}

Enter EmailAddress
    [Arguments]    ${email}
    Input Text    ${TXT_EMAIL}    ${email}

Enter Password
    [Arguments]    ${password}
    Input Text    ${TXT_PASSWORD}    ${password}

Click Login Button
    Click Button    ${BTN_LOGIN}

Verify Successful Login
    Title Should Be    My Account    10 seconds