*** Settings ***
Documentation    Checkout form and overview verification.

*** Keywords ***
Enter Checkout Information
    [Documentation]    Complete customer information and advance to order overview.
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Wait Until Element Is Visible    id=first-name
    Input Text    id=first-name    ${first_name}
    Input Text    id=last-name    ${last_name}
    Input Text    id=postal-code    ${postal_code}
    Click Button    id=continue
    Wait Until Keyword Succeeds    10s    500ms    Location Should Contain    checkout-step-two.html
    Element Text Should Be    css=.title    Checkout: Overview

Checkout Overview Should Contain Product With Quantity
    [Documentation]    Check exact product and quantity in the checkout summary.
    [Arguments]    ${product_name}    ${expected_quantity}
    ${row}=    Set Variable    xpath=//div[contains(concat(' ', normalize-space(@class), ' '), ' cart_item ')][.//div[contains(concat(' ', normalize-space(@class), ' '), ' inventory_item_name ') and normalize-space(.)='${product_name}']]
    Wait Until Element Is Visible    ${row}
    Element Text Should Be    ${row}//div[contains(concat(' ', normalize-space(@class), ' '), ' cart_quantity ')]    ${expected_quantity}

Checkout Overview Product Count Should Be
    [Documentation]    Confirm no unexpected summary items were included.
    [Arguments]    ${expected_count}
    ${count}=    Get Element Count    css=.cart_item
    Should Be Equal As Integers    ${count}    ${expected_count}
