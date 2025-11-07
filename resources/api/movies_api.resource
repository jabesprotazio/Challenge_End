*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   base_api.resource

*** Variables ***
${MOVIES_ENDPOINT}    /movies

*** Keywords ***
Get All Movies
    ${response}=    GET    ${API_BASE_URL}${MOVIES_ENDPOINT}
    [Return]    ${response}

Get Movie By ID
    [Arguments]    ${movie_id}
    ${response}=    GET    ${API_BASE_URL}${MOVIES_ENDPOINT}/${movie_id}
    [Return]    ${response}

Search Movies
    [Arguments]    ${search_term}
    ${params}=    Create Dictionary    search=${search_term}
    ${response}=    GET    ${API_BASE_URL}${MOVIES_ENDPOINT}    params=${params}
    [Return]    ${response}

Filter Movies By Genre
    [Arguments]    ${genre}
    ${params}=    Create Dictionary    genre=${genre}
    ${response}=    GET    ${API_BASE_URL}${MOVIES_ENDPOINT}    params=${params}
    [Return]    ${response}