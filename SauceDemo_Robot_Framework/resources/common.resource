*** Settings ***
Documentation    Shared browser setup and teardown. One fresh browser per test.
Library          SeleniumLibrary
Variables        ../data/config.py

*** Keywords ***
Open SauceDemo
    [Documentation]    Open SauceDemo and wait until login form is ready.
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    10 seconds
    Wait Until Element Is Visible    id=user-name

Close SauceDemo
    [Documentation]    Always close the browser even if an assertion failed.
    Close All Browsers
