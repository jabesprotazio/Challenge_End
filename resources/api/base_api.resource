*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${API_BASE_URL}    http://localhost:3000/api

*** Keywords ***
API Setup
    Create Session    cinema_api    ${API_BASE_URL}

API Teardown
    Delete All Sessions