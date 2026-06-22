*** Settings ***
Library    SeleniumLibrary
Library    Collections
Variables    ../Variables/Locators.py
Resource    ../Keywords/CommonUtility.robot

*** Keywords ***

Get Count Of All Links From Page
    [Arguments]    @{links}
    ${link_count}=    Get Length    ${links}
    Log To Console    Total Links Found: ${link_count}
    RETURN    ${link_count}

Get All Links From Page
    @{links}=    Get WebElements    ${BrokenLinks}
    ${count}=    Get Count Of All Links From Page    @{links}
    Verify Broken Links    @{links}
    RETURN    ${count}

