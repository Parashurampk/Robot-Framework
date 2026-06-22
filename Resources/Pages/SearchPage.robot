*** Settings ***
Library    SeleniumLibrary
Library    Collections
Variables    ../Variables/Locators.py

*** Keywords ***
Search Product
    [Arguments]    ${product_name}
    Input Text    ${TXT_SEARCH}    ${product_name}
    Click Element    ${BTN_SEARCH}

Search Empty Product
    Clear Element Text    ${TXT_SEARCH}
    Click Element    ${BTN_SEARCH}

Select Product
    [Arguments]    ${product_name}
    Click Element
    ...    xpath=//a[normalize-space()='${product_name}']

Verify Search Page Opened
    Wait Until Page Contains Element    ${TXT_SEARCH}

Get Search Results Count
    @{products}=    Get WebElements    ${SEARCH_PRODUCTS}
    ${count}=    Get Length    ${products}
    RETURN    ${count}

Get Product Names
    @{products}=    Get WebElements
    ...    xpath=//div[contains(@class,'product-thumb')]//h4/a

    @{names}=    Create List

    FOR    ${product}    IN    @{products}
        ${name}=    Get Text    ${product}
        Append To List    ${names}    ${name}
    END

    RETURN    @{names}

Get No Product Message
    Wait Until Element Is Visible    ${NO_PRODUCT_MESSAGE}
    ${message}=    Get Text    ${NO_PRODUCT_MESSAGE}
    RETURN    ${message}