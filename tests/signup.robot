*** Settings ***
Documentation           Cenarios de testes do cadastro de usuarios

Library    Browser
Library    FakerLibrary

Resource    ../resources/base.resource
Resource    ../resources/pages/SignupPage.resource



Test Setup       Start Session
Test Teardown    Take Screenshot


*** Test Cases ***

Deve poder cadastrar um novo usuario
    [Tags]     Cad

    ${user}        Create Dictionary        
    ...    name=Rafael pereira    
    ...    email=rafael.pereira@gmail.com      
    ...    password=123456   
 

    Remove user from database    ${user}[email]

    Go to signup page
    Submit signup form    ${user}
    Notice should be       Boas vindas ao Mark85, o seu gerenciador de tarefas.



Nao deve permitir o cadastro com email duplicado
    [Tags]    dup

    ${user}        Create Dictionary    
    ...    name=Pereira Rafael     
    ...    email=pereiararafael@gmail.com    
    ...    password=123456


    Remove user from database    ${user}[email]
    Insert user from database    ${user}

    Go to signup page
    Submit signup form     ${user}
    Notice should be       Oops! Já existe uma conta com o e-mail informado.


Campos obrigatorios 
    [Tags]    Obrigatorios

    ${user}  Create Dictionary
    ...    name=${EMPTY} 
    ...    email=${EMPTY} 
    ...    password=${EMPTY}

    Go to signup page
    Submit signup form    ${user}

    Alert should be    Informe seu nome completo
    Alert should be    Informe seu e-email
    Alert should be    Informe uma senha com pelo menos 6 digitos



Não deve cadastrar co email incorreto

    [Tags]    emailincorreto

    ${user}    Create Dictionary
    ...        name=Enzo pereira
    ...        email=enzo.com.br
    ...        password=123456

    Go to signup page
    Submit signup form    ${user}

    Alert should be    Digite um e-mail válido

Não deve cadastrar com senha muito curta    
    [Tags]    temp
    @{password_list}    Create List    1    12    123    1234    12345

    FOR    ${password}    IN    @{password_list}
           ${user}  Create Dictionary
    ...    name=Enzo Pereira 
    ...    email=enzo@gmail.com 
    ...    password=${password}

           Go to signup page
           Submit signup form    ${user}

           Alert should be    Informe uma senha com pelo menos 6 digitos

    END    

Não deve cadastrar com senha de 1 digito
    [Tags]    short_pass
    [Template]    
    Short password    1

Não deve cadastrar com senha de 2 digito
    [Tags]    short_pass
    [Template]    
    Short password    12

Não deve cadastrar com senha de 3 digito
    [Tags]    short_pass
    [Template]    
    Short password    123

Não deve cadastrar com senha de 4 digito
    [Tags]    short_pass
    [Template]    
    Short password    1234

Não deve cadastrar com senha de 5 digito
    [Tags]    short_pass
    [Template]    
    Short password    12345                

    
*** Keywords ***

Short password
    [Arguments]    ${short_pass}

    ${user}  Create Dictionary
    ...    name=Enzo Pereira 
    ...    email=enzo@gmail.com 
    ...    password=${short_pass}

    Go to signup page
    Submit signup form    ${user}

    Alert should be    Informe uma senha com pelo menos 6 digitos

