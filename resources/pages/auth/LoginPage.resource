*** Settings ***
Resource    ../base.resource

*** Variables ***
${LOGIN_URL}           login
${EMAIL_FIELD}         css=#email
${PASSWORD_FIELD}      css=#password
${LOGIN_BUTTON}        //button[contains(text(), 'Entrar')]
${ALERT_ERROR}         .alert-error
${ALERT_MESSAGE}       .alert-error .alert-content
${EXPECTED_ERROR_MSG}  Invalid email or password

*** Keywords ***
Navigate To Login Page
    Go To    ${BASE_URL}${LOGIN_URL}
    Wait For Elements State    ${EMAIL_FIELD}    visible    10s
    Log    Página de login carregada

Input Login Credentials
    [Arguments]    ${email}    ${password}
    Fill Text    ${EMAIL_FIELD}    ${email}
    Fill Text    ${PASSWORD_FIELD}    ${password}
    Log     Credenciais preenchidas: ${email}

Click Login Button
    Click    ${LOGIN_BUTTON}
    Log      Botão de login clicado

Login Should Succeed
    Wait For Elements State    text=Welcome to Cinema App    visible    10s
    Log     Login realizado com sucesso
    ${current_url}=    Get Url
    Should Not Contain    ${current_url}    /login

Login Should Fail
    Sleep    3s
    
    ${current_url}=    Get Url
    Should Contain    ${current_url}    /login
    Log    Login falhou - Permaneceu na página de login
    
    Wait For Elements State    ${EMAIL_FIELD}    visible    5s
    Wait For Elements State    ${PASSWORD_FIELD}    visible    5s
    
    Take Screenshot
    Log     Login falhou corretamente