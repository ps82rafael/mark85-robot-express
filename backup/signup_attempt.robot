*** Settings ***
Documentation        Cenarios de tentativas de cadastro com senhas muito curta

Resource    ../resources/base.resource
Resource    ../resources/pages/SignupPage.resource

Test Template    Short password


Test Setup       Start Session
Test Teardown    Take Screenshot


*** Test Cases ***
Não deve cadastrar com senha de 1 digitos     1
Não deve cadastrar com senha de 2 digitos     12
Não deve cadastrar com senha de 3 digitos     123
Não deve cadastrar com senha de 4 digitos     1234
Não deve cadastrar com senha de 5 digitos     12345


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
