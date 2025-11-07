*** Settings ***
Resource    ../base.resource   


*** Variables ***
${MOVIE_GRID}             css=.movie-card                    # Container dos filmes
${MOVIE_CARD}             css=.movie-card                     # Card individual
${MOVIE_TITLE}            css=.movie-title                    # Título do filme
${MOVIE_COUNT_TEXT}       css=.movie-count                    # Texto "X filmes encontrados"
${BUTTON_MOVIE_POSTER}    css=a[href='/movies']
${count}    


*** Keywords ***
Navigate To Movies Page
    Open Application
    Click     header[class='header'] li:nth-child(1) a:nth-child(1)     
    Wait For Elements State    ${MOVIE_GRID}    visible    10s
    Log    Página de filmes carregada

Verify Movies List Is Loaded
    Get Element Count    ${MOVIE_GRID}
    

Get Movie Count
    ${count}= Get Element Count  ${MOVIE_CARD}
    RETURN   ${count}

Get First Movie Title
    ${title}=    Get Text    ${MOVIE_TITLE}
    ${title}=    Strip String    ${title}
    [Return]    ${title}

Verify Movie Title Equals
    [Arguments]    ${expected_title}
    ${actual_title}=    Get First Movie Title
    Should Be Equal As Strings    ${actual_title}    ${expected_title}
    Log     Título verificado: "${actual_title}"

Verify Movie Title Contains
    [Arguments]    ${expected_text}
    ${actual_title}=    Get First Movie Title
    Should Contain    ${actual_title}    ${expected_text}
    Log     Título contém: "${expected_text}"

# Teardown Test
#     Run Keyword If Test Failed    Take Screenshot
#     Close Browser