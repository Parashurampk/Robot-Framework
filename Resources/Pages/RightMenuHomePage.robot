*** Settings ***

Library    SeleniumLibrary
Library    Collections
Variables    ../Variables/Locators.py

*** Keywords ***
Get Account Menu Items
    Wait Until Page Contains Element    ${ACCOUNT_MENU_ITEMS}    10s
    @{menu_elements}=    Get WebElements    ${ACCOUNT_MENU_ITEMS}
    @{menu_names}=    Create List

    FOR    ${menu}    IN    @{menu_elements}

        ${text}=    Get Text    ${menu}

        Append To List    ${menu_names}    ${text}

    END
    RETURN    @{menu_names}