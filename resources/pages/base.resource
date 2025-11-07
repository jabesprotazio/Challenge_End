*** Settings ***
Library    Collections
Library    String
Library    OperatingSystem
Library    Browser

*** Variables ***
${BASE_URL}        http://localhost:3002/  
${BROWSER}         chromium


*** Keywords ***
Open Application
    New Browser    ${BROWSER}     headless=false
    New Page    ${BASE_URL}
    Wait For Elements State    text=Welcome to Cinema App    visible    2
    Log     Aplicação aberta com sucesso

Teardown Test
    Run Keyword If Test Failed    Take Screenshot
    Close Browser

