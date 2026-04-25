*** Settings ***
Documentation        Açoes e elementos da pagina de login

Library    Browser
Library    String

*** Keywords ***
Submet login form
    [Arguments]    ${user}

    Fill Text    css=input[placeholder="E-mail"]   ${user}[email]
    Fill Text    css=input[placeholder="Senha"]    ${user}[password]

    Click    id=buttonLogin


