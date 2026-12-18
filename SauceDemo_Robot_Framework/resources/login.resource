*** Settings ***
Documentation    Login form actions and page validations.

*** Keywords ***
Login With Credentials
    [Documentation]    Enter supplied credentials and submit login form.
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    id=user-name
    Input Text    id=user-name    ${username}
    Input Password    id=password    ${password}
    Click Button    id=login-button

Products Page Should Be Displayed
    [Documentation]    Confirm inventory route and the Products heading.
    Wait Until Keyword Succeeds    10s    500ms    Location Should Contain    inventory.html
    Wait Until Element Is Visible    css=.inventory_list
    Element Text Should Be    css=.title    Products

Invalid Login Error Should Be Displayed
    [Documentation]    Ensure a visible login error describes invalid credentials.
    Wait Until Element Is Visible    css=[data-test="error"]
    Element Should Contain    css=[data-test="error"]    ${ERROR_MESSAGE}
    Element Should Be Visible    id=login-button
