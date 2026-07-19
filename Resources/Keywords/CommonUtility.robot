*** Settings ***

Library    SeleniumLibrary
Variables    ../Variables/Config.py

*** Keywords ***

#============================== Browser Keywords =========================
Open Application
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Close Application
    Close All Browsers

Refresh Current Page
    Reload Page

Navigate Back
    Go Back

Navigate Forward
    Execute Javascript    window.history.forward()

Get Current URL
    ${url}=    Get Location
    RETURN    ${url}

Get Page Title
    ${title}=    Get Title
    RETURN    ${title}

#============================== Screenshot Keywords =========================
Take Screenshot
    [Arguments]    ${name}
    Capture Page Screenshot    ${EXECDIR}/Screenshots/${name}.png

Take Screenshot On Failure
    Capture Page Screenshot    ${EXECDIR}/Screenshots/${TEST NAME}.png

#============================== Wait Keywords =========================
Wait For Page Load
    Wait Until Element Is Visible    xpath=//body

Wait For Element
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}

Wait And Click
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    Click Element    ${locator}

Wait And Input Text
    [Arguments]    ${locator}    ${text}
    Wait Until Element Is Visible    ${locator}
    Input Text    ${locator}    ${text}

#============================== Scroll Keywords =========================
Scroll To Bottom
    Execute Javascript    window.scrollTo(0, document.body.scrollHeight)

Scroll To Top
    Execute Javascript    window.scrollTo(0,0)

Scroll To Element
    [Arguments]    ${locator}
    Scroll Element Into View    ${locator}

#============================== Dropdown Keywords =========================
Select Dropdown By Label
    [Arguments]    ${locator}    ${text}
    Select From List By Label    ${locator}    ${text}

Select Dropdown By Value
    [Arguments]    ${locator}    ${value}
    Select From List By Value    ${locator}    ${value}

Select Dropdown By Index
    [Arguments]    ${locator}    ${index}
    Select From List By Index    ${locator}    ${index}

Get Dropdown Options
    [Arguments]    ${locator}
    @{options}=    Get List Items    ${locator}
    RETURN    @{options}

#============================== Link Keywords =========================
Get All Links
    @{links}=    Get WebElements    xpath=//a[@href]
    RETURN    @{links}

Verify Broken Links
    [Arguments]    @{links}
    FOR    ${link}    IN    @{links}
        ${href}=    Get Element Attribute    ${link}    href
        Log To Console    ${href}
    END

#============================== Window Handling Keywords =========================
Switch To New Window
    Switch Window    NEW

Switch To Main Window
    Switch Window    MAIN

Get Window Titles
    @{titles}=    Get Window Titles
    RETURN    @{titles}

Get Window Handles
    @{handles}=    Get Window Handles
    RETURN    @{handles}

#============================== Alert Handling Keywords =========================
Accept Alert Popup
    Handle Alert    ACCEPT

Dismiss Alert Popup
    Handle Alert    DISMISS

Get Alert Message
    ${msg}=    Handle Alert    LEAVE
    RETURN    ${msg}

#============================== Table Handling Keywords =========================
Get Table Row Count
    [Arguments]    ${table_locator}
    @{rows}=    Get WebElements    ${table_locator}//tr
    ${count}=    Get Length    ${rows}
    RETURN    ${count}

Get Table Column Count
    [Arguments]    ${table_locator}
    @{cols}=    Get WebElements    ${table_locator}//th
    ${count}=    Get Length    ${cols}
    RETURN    ${count}

Get Table Cell Value
    [Arguments]    ${table_locator}    ${row}    ${column}
    ${value}=    Get Text    xpath=${table_locator}//tr[${row}]//td[${column}]
    RETURN    ${value}

#============================== Frame Handling Keywords =========================
Switch To Frame
    [Arguments]    ${locator}
    Select Frame    ${locator}

Switch To Default Content
    Unselect Frame

#============================== Mouse Action Keywords =========================
Mouse Hover
    [Arguments]    ${locator}
    Mouse Over    ${locator}

Double Click On Element
    [Arguments]    ${locator}
    Double Click Element    ${locator}

Right Click On Element
    [Arguments]    ${locator}
    Open Context Menu    ${locator}

Drag And Drop Element
    [Arguments]    ${source}    ${target}
    Drag And Drop    ${source}    ${target}

#============================== Keyboard Action Keywords =========================
Press Enter Key
    [Arguments]    ${locator}
    Press Keys    ${locator}    ENTER

Press Escape Key
    [Arguments]    ${locator}
    Press Keys    ${locator}    ESC

Press Tab Key
    [Arguments]    ${locator}
    Press Keys    ${locator}    TAB

Clear Text Field
    [Arguments]    ${locator}
    Clear Element Text    ${locator}

#============================== Element Verification Keywords =========================
Verify Element Is Visible
    [Arguments]    ${locator}
    Element Should Be Visible    ${locator}

Verify Element Is Enabled
    [Arguments]    ${locator}
    Element Should Be Enabled    ${locator}

Verify Element Is Disabled
    [Arguments]    ${locator}
    Element Should Be Disabled    ${locator}

Verify Element Text
    [Arguments]    ${locator}    ${expected}
    Element Text Should Be    ${locator}    ${expected}

Verify Page Contains Text
    [Arguments]    ${text}
    Page Should Contain    ${text}

Verify Page Does Not Contain Text
    [Arguments]    ${text}
    Page Should Not Contain    ${text}