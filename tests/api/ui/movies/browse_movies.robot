*** Settings ***
Resource    ../../../../resources/pages/movies/MovieListPage.resource
Resource    ../../../../resources/pages/base.resource


*** Test Cases ***
Verificar Que Lista De Filmes Carrega Corretamente
    [Tags]    movies    smoke
    Navigate To Movies Page
    Verify Movies List Is Loaded

Verificar Filme Especifico
    Navigate To Movies Page
    Verify Movies List Is Loaded
    Verify Movie Title Equals     Poeira em alto mar
    
    