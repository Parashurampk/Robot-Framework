*** Settings ***

Library    SeleniumLibrary
Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Pages/HomePage.robot
Library    Collections
Test Teardown    Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***

Verify Menu Items
    Open Application

    @{actual_menu}=    Get Text Of Menu Items

    @{expected_menu}=    Create List
    ...    Desktops
    ...    Laptops & Notebooks
    ...    Components
    ...    Tablets
    ...    Software
    ...    Phones & PDAs
    ...    Cameras
    ...    MP3 Players

    Lists Should Be Equal        ${actual_menu}    ${expected_menu}

    Close Application


