*** Settings ***
Library    SeleniumLibrary
Variables  ../../config/variables.py

*** Keywords ***
Setup Browser
    [Arguments]    ${url}=${BASE_URL}    ${browser}=${BROWSER}
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${chrome_options}    add_argument    --headless
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --disable-dev-shm-usage
    # In GitHub Actions / Docker, we usually need these options.
    # For local headful runs, you can comment out the headless option.
    
    Open Browser    ${url}    ${browser}    options=${chrome_options}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}
    Set Selenium Timeout    ${TIMEOUT}

Teardown Browser
    Close All Browsers

Wait And Click
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    Click Element    ${locator}

Wait And Input Text
    [Arguments]    ${locator}    ${text}
    Wait Until Element Is Visible    ${locator}
    Input Text    ${locator}    ${text}
