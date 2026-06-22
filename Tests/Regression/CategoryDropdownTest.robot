*** Settings ***

Library    SeleniumLibrary

Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Pages/CategoryDropdownPage.robot

*** Test Cases ***

Verify Product Sorting

    Open Application

    Search Product    Mac

    Select All Categories

    Sort Products    Default
    Sort Products    Name (A - Z)
    Sort Products    Name (Z - A)
    Sort Products    Price (Low > High)
    Sort Products    Price (High > Low)

    Print Sort Options
    Close Application