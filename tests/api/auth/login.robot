*** Settings ***
Resource    ../../../resources/api/auth_api.resource

Suite Setup    API Setup

*** Variables ***
${VALID_EMAIL}      adminisr@example.com
${VALID_PASSWORD}   admin123 
${INVALID_EMAIL}    nonexistent@example.com
${WRONG_PASSWORD}   wrongpassword

*** Test Cases ***
Successful Login With Valid Credentials Via API
    [Tags]    api    auth    login    
    ${response}=    Login User    ${VALID_EMAIL}    ${VALID_PASSWORD}
    Should Be Equal As Strings    ${response.status_code}    200


Failed Login With Invalid Password
    [Tags]    api    auth    login
    ${response}=    Login User    ${INVALID_EMAIL}    ${WRONG_PASSWORD}
    Should Be Equal As Strings    ${response.status_code}    401
    Should Be Equal As Strings    ${response.json()}[message]    Invalid email or password

Failed Login With Non-existent Email
    [Tags]    api    auth    login
    ${response}=    Login User    nonexistent@example.com    ${VALID_PASSWORD}
    Should Be Equal As Strings    ${response.status_code}    401