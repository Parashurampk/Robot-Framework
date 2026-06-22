*** Settings ***

Library    SeleniumLibrary
Resource    ../Pages/LoginPage.robot
Variables    ../Variables/Config.py

*** Keywords ***

Login With Valid Credentials

    Enter EmailAddress    ${email}
    Enter Password    ${password}
    Click Login Button

