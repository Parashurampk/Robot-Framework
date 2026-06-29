*** Settings ***

Library    SeleniumLibrary
Variables    ../Variables/Locators.py

*** Keywords ***

Click on MyAccount Tab
    Click Element     ${LINK_MY_ACCOUNT}

Click on Resister Tab
    Click Element    ${LINK_REGISTER}

Enter First Name
    [Arguments]    ${firstName}
    Input Text    ${TXT_FIRSTNAME}  ${firstName}

Enter Last Name
    [Arguments]    ${lastName}
    Input Text    ${TXT_LASTNAME}  ${lastName}

Enter Email
    [Arguments]    ${email}
    Input Text    ${TXT_EMAIL}  ${email}

Enter Telephone Number
    [Arguments]    ${number}
    Input Text    ${TXT_TELEPHONE}  ${number}

Enter Password
    [Arguments]   ${pass}
    Input Text    ${TXT_REGISTER_PASSWORD}  ${pass}

Enter RePassword
    [Arguments]   ${RePass}
    Input Text    ${TXT_CONFIRM_PASSWORD}  ${RePass}

Select NO Radio button
   Click Element    ${RADIO_NEWSLETTER_NO}

Enable Policy checkBox
    Select Checkbox    ${CHK_PRIVACY_POLICY}

Click the Continue Button
    Click Button    ${BTN_CONTINUE}

Verify Success message
    Page Should Contain    Your Account Has Been Created!
