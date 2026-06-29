*** Settings ***
Library    ../Libraries/DatabaseLibrary.py

*** Keywords ***

Verify User Exists
    [Arguments]    ${email}
    ${query}=    Set Variable    SELECT * FROM users WHERE email='${email}'
    ${result}=    Execute Query    ${query}
    Should Not Be Empty    ${result}

Validate Record Count
    [Arguments]    ${expected_count}
    ${query}=    Set Variable    SELECT COUNT(*) FROM users
    ${result}=    Execute Query    ${query}
    Should Be Equal As Integers    ${result}[0][0]    ${expected_count}

Validate Order Status
    [Arguments]    ${order_id}    ${expected_status}
    ${query}=    Set Variable    SELECT status FROM orders WHERE order_id=${order_id}
    ${result}=    Execute Query    ${query}
    Should Be Equal    ${result}[0][0]    ${expected_status}

Validate Customer City
    [Arguments]    ${customer_id}    ${expected_city}
    ${query}=    Set Variable    SELECT city FROM customer WHERE id=${customer_id}
    ${result}=    Execute Query    ${query}
    Should Be Equal    ${result}[0][0]    ${expected_city}

Validate Employee Deleted
    [Arguments]    ${employee_id}
    ${query}=    Set Variable    SELECT * FROM employee WHERE id=${employee_id}
    ${result}=    Execute Query    ${query}
    Should Be Empty    ${result}


#Instead of creating a separate keyword for every SQL query, create generic database keywords.

#*** Keywords ***
#Execute Select Query
#    [Arguments]    ${query}
#    ${result}=    Execute Query    ${query}
#    RETURN    ${result}