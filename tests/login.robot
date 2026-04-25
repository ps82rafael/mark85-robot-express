*** Settings ***
Documentation        Cenarios de autenticação do usuario
Library         Collections
Resource    ../resources/base.resource
Resource    pages/components/Notice.resource

Test Setup    Start Session
Test Teardown    Take Screenshot

*** Test Cases ***
Deve poder logar com um usuario pre-cadastrado

    ${user}    Create Dictionary
    ...    name=Rafael pereira    
    ...    email=rafael.pereira@gmail.com      
    ...    password=123456   

    Remove user from database    ${user}[email]
    Insert user from database    ${user}
        
    Submet login form        ${user}
    User shoul be logged in    ${user}[name]

Não deve çogar com senha incorreta

    ${user}    Create Dictionary
    ...    name=Steve Woz    
    ...    email=woz@apple.com    
    ...    password=123456   

    Remove user from database    ${user}[email]
    Insert user from database    ${user}

    Set To Dictionary    ${user}    password=abd123
        
    Submet login form        ${user}

    Notice should be          Ocorreu um erro ao fazer login, verifique suas credenciais.


    

