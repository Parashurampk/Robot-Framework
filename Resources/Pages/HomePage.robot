*** Settings ***
Library    SeleniumLibrary
Library    Collections
Variables    ../Variables/Locators.py

*** Keywords ***

#Get Text Of Menu Items
#    Wait Until Page Contains Element    ${MENU_ITEMS}    10s            #If you want print then use this
#    @{menu_texts}=    Get WebElements    ${MENU_ITEMS}
#
#    FOR    ${menu}    IN    @{menu_texts}
#
#        ${text}=    Get Text    ${menu}
#
#        Log To Console    ${text}
#
#    END

Get Text Of Menu Items                                      # If we want to store in List then compare use this
    @{menu_elements}=    Get WebElements    ${MENU_ITEMS}
    @{menu_names}=    Create List
    FOR    ${menu}    IN    @{menu_elements}
        ${text}=    Get Text    ${menu}
        Append To List    ${menu_names}    ${text}

    END

    RETURN    @{menu_names}
