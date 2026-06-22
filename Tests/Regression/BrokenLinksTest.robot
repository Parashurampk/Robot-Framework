*** Settings ***
Library    SeleniumLibrary
Resource    ../../Resources/Keywords/CommonUtility.robot
Resource    ../../Resources/Pages/BrokenLinksPage.robot


*** Test Cases ***
Validate Broken Links
     Open Application
     Get Count Of All Links From Page
     Get All Links From Page
     Close Application
    


