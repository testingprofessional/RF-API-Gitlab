*** Settings ***
Resource       ../../resources/keywords.robot
Suite Setup    Create API Session
Suite Teardown    Delete All Sessions

*** Test Cases ***
Get User Successfully
    ${response}=    Get User    1
    Should Be Equal As Strings    ${response.json()}[username]    Bret

Get User Email Successfully
    ${response}=    Get User    1
    Should Be Equal As Strings    ${response.json()}[email]    Sincere@april.biz
