*** Settings ***
Library     SeleniumLibrary

Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Pages/SearchPage.robot

Test Setup       Open Application

Test Teardown    Run Keywords
...              Run Keyword If Test Failed    Take Screenshot On Failure
...              AND
...              Close Application

*** Test Cases ***

Verify User Able To Get Count Of Search Products
    Search Product    Mac

    ${count}=    Get Search Results Count

    Log To Console    Total Products Found : ${count}

    Should Be True    ${count} > 0

Valid Product Search
    Search Product    MacBook

    @{products}=    Get Product Names

    List Should Contain Value
    ...    ${products}
    ...    MacBook

Partial Product Search
    Search Product    Mac

    @{products}=    Get Product Names

    FOR    ${product}    IN    @{products}
        Should Contain
        ...    ${product}
        ...    Mac
    END

Invalid Product Search
    Search Product    XYZ123

    ${message}=    Get No Product Message

    Should Be Equal
    ...    ${message}
    ...    There is no product that matches the search criteria.

Empty Product Search
    Search Empty Product

    Verify Search Page Opened

Special Character Search
    Search Product    @#$%

    ${message}=    Get No Product Message

    Should Be Equal
    ...    ${message}
    ...    There is no product that matches the search criteria.