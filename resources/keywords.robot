*** Settings ***
Library      RequestsLibrary
Variables    variables.py

*** Keywords ***
Create API Session
    Create Session    jsonplaceholder    ${BASE_URL}    verify=${True}

Get User
    [Arguments]    ${user_id}
    ${response}=    GET On Session
    ...    jsonplaceholder
    ...    /users/${user_id}
    ...    expected_status=200
    RETURN    ${response}
