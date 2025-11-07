*** Settings ***
Resource    ../../../../resources/pages/auth/LoginPage.resource
Resource    ../../../../resources/pages/base.resource

Test Setup    Open Application
Test Teardown  Teardown Test

*** Test Cases ***
Successful User Login Via UI
    [Tags]    ui    auth    login    smoke
    Navigate To Login Page
    Input Login Credentials    adminisr@example.com   admin123   
    Click Login Button
    Login Should Succeed
    Log     Login realizado com sucesso!

Failed Login With Wrong Password Via UI
    [Tags]    ui    auth    login
    Navigate To Login Page
    Input Login Credentials    adminisr@example.com    wrongpassword
    Click Login Button
    Login Should Fail 
    Log    Login com senha errada rejeitado corretamente

Failed Login With Invalid Email Via UI
    [Tags]    ui    auth    login
    Navigate To Login Page
    Input Login Credentials    invalid@example.com    admin123
    Click Login Button
    Login Should Fail 
    Log     Login com email inválido rejeitado corretamente