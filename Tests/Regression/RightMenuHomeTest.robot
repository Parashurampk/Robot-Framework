*** Settings ***

Library    SeleniumLibrary
Library    Collections
Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Pages/RightMenuHomePage.robot
Test Teardown    Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***
Verify Account Menu Items
    Open Application
    Go To    ${BASE_URL}/index.php?route=account/login

    @{actual_menu}=    Get Account Menu Items
    @{expected_menu}=    Create List
    ...    Login
    ...    Register
    ...    Forgotten Password
    ...    My Account
    ...    Address Book
    ...    Wish List
    ...    Order History
    ...    Downloads
    ...    Recurring payments
    ...    Reward Points
    ...    Returns
    ...    Transactions
    ...    Newsletter

    Lists Should Be Equal    ${actual_menu}    ${expected_menu}
    Close Application