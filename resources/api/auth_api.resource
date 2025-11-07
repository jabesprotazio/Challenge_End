*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   base_api.resource    

*** Variables ***
${AUTH_ENDPOINT}    /v1/auth
${expected_status}    401

*** Keywords ***
Register New User
    [Arguments]    ${name}    ${email}    ${password}
    ${headers}=    Create Dictionary    Content-Type=application/json
    ${body}=    Create Dictionary    
    ...    name=${name}    
    ...    email=${email}    
    ...    password=${password}
    
    ${response}=    POST    ${API_BASE_URL}/register    
    ...    json=${body}    
    ...    headers=${headers}
    
    RETURN    ${response}

Login User
    [Arguments]    ${email}    ${password}
    ${headers}=    Create Dictionary    Content-Type=application/json
    ${body}=    Create Dictionary    
    ...    email=${email}    
    ...    password=${password}
    
    ${response}=    POST    ${API_BASE_URL}${AUTH_ENDPOINT}/login    
    ...    json=${body}    
    ...    headers=${headers}
    ...    expected_status=any
    
    RETURN    ${response}

Get Auth Token
    [Arguments]    ${email}    ${password}
    ${response}=    Login User    ${email}    ${password}
    Should Be Equal As Strings    ${response.status_code}    200
    ${token}=    Set Variable    ${response.json()}[token]
    RETURN    ${token}