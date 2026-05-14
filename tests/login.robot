*** Settings ***
Documentation            Cenários de autenticação do usuário

Library           Collections
Resource          ../resources/base.resource

Test Setup        Start Session
Test Teardown     Take Screenshot

*** Test Cases ***
Deve poder logar com um usuário pré-cadastrado

    ${user}            Create Dictionary
    ...    name=Pablo Ramao
    ...    email=pabloramao@hotmail.com  
    ...    password=12345678

    Remove user from database        ${user}[email]
    Insert user from database        ${user}

    Submit login form               ${user}
    User should be logged in        ${user}[name]


Não deve logar com senha incorreta
    [Tags]    pass_error

    ${user}            Create Dictionary
    ...    name=Rob Halforc
    ...    email=robhalford@hotmail.com  
    ...    password=12345678

    Remove user from database        ${user}[email]
    Insert user from database        ${user}

#forçar a alteraçõ da senha pra testar senha digitada com erro
    Set To Dictionary       ${user}    password=97987666

    Submit login form       ${user}

    Notice Should be        Ocorreu um erro ao fazer login, verifique suas credenciais.

    Sleep    2
