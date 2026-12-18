*** Settings ***
Documentation    Shopping cart assertions and checkout entry.

*** Keywords ***
Cart Should Contain Product With Quantity
    [Documentation]    Check exact item name and quantity within the same cart row.
    [Arguments]    ${product_name}    ${expected_quantity}
    ${row}=    Set Variable    xpath=//div[contains(concat(' ', normalize-space(@class), ' '), ' cart_item ')][.//div[contains(concat(' ', normalize-space(@class), ' '), ' inventory_item_name ') and normalize-space(.)='${product_name}']]
    Wait Until Element Is Visible    ${row}
    Element Text Should Be    ${row}//div[contains(concat(' ', normalize-space(@class), ' '), ' cart_quantity ')]    ${expected_quantity}

Cart Product Count Should Be
    [Documentation]    Confirm total distinct product rows in cart.
    [Arguments]    ${expected_count}
    ${items}=    Get Element Count    css=.cart_item
    Should Be Equal As Integers    ${items}    ${expected_count}

Proceed To Checkout
    [Documentation]    Open the customer-details step of checkout.
    Click Button    id=checkout
    Wait Until Keyword Succeeds    10s    500ms    Location Should Contain    checkout-step-one.html
    Element Text Should Be    css=.title    Checkout: Your Information
