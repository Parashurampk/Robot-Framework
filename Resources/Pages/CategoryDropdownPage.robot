*** Settings ***

Library    SeleniumLibrary
Variables    ../Variables/Locators.py

*** Keywords ***
Search Product
    [Arguments]    ${product}

    Wait Until Element Is Visible    ${TXT_SEARCH}    10s
    Input Text    ${TXT_SEARCH}    ${product}
    Click Element    ${BTN_SEARCH}

Select All Categories
    Wait Until Element Is Visible    ${ALL_CATEGORIES}    10s
    Select From List By Label    ${ALL_CATEGORIES}    All Categories

Sort Products
    [Arguments]    ${sort_option}
    Wait Until Element Is Visible    ${SORT_DROPDOWN}    10s
    Select From List By Label    ${SORT_DROPDOWN}    ${sort_option}

Print Sort Options
    ${options}=    Get List Items    ${SORT_DROPDOWN}
    Log To Console    Available Sort Options:
    FOR    ${option}    IN    @{options}
        Log To Console    ${option}
    END