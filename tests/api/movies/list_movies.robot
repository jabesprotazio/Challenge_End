*** Settings ***
Resource    ../../../resources/api/movies_api.resource
Resource    ../../../resources/pages/base.resource

Suite Setup    API Setup

*** Test Cases ***
Get All Movies Successfully
    [Tags]    api    movies    smoke
    ${response}=    Get All Movies
    Should Be Equal As Strings    ${response.status_code}    200
    ${movies}=    Set Variable    ${response.json()}
    Should Not Be Empty    ${movies}
    Log    Total de filmes encontrados: ${movies}[total]

Search Movies By Title
    [Tags]    api    movies    search
    ${response}=    Search Movies    Avengers
    Should Be Equal As Strings    ${response.status_code}    200
    ${movies}=    Set Variable    ${response.json()}
    Should Not Be Empty    ${movies}

Filter Movies By Genre
    [Tags]    api    movies    filter
    ${response}=    Filter Movies By Genre    Action
    Should Be Equal As Strings    ${response.status_code}    200
    ${movies}=    Set Variable    ${response.json()}
    Should Not Be Empty    ${movies}