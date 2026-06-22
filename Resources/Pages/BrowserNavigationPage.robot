*** Settings ***

Library    SeleniumLibrary
Variables    ../Variables/Locators.py
Variables    ../Variables/Config.py

*** Keywords ***
Open Home Page
    Go To    ${BASE_URL}
    Wait Until Page Contains Element    ${LINK_MY_ACCOUNT}    10s

Click On My Account Tab
    Wait Until Element Is Visible    ${LINK_MY_ACCOUNT}    10s
    Click Element    ${LINK_MY_ACCOUNT}

Navigate To Login Page
    Wait Until Element Is Visible    ${LINK_LOGIN}    10s
    Click Element    ${LINK_LOGIN}