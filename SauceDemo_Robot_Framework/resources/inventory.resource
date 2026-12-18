*** Settings ***
Documentation    Product-list actions and cart badge checks.

*** Keywords ***
Add Product To Cart
    [Documentation]    Select product using stable SauceDemo data-test ID.
    [Arguments]    ${product_id}
    ${locator}=    Set Variable    css=[data-test="add-to-cart-${product_id}"]
    Wait Until Element Is Visible    ${locator}
    Click Button    ${locator}
    Wait Until Element Is Visible    css=[data-test="remove-${product_id}"]

Cart Badge Should Show
    [Documentation]    Check number of units shown in cart badge.
    [Arguments]    ${expected_count}
    Wait Until Element Is Visible    css=.shopping_cart_badge
    Element Text Should Be    css=.shopping_cart_badge    ${expected_count}

Open Shopping Cart
    [Documentation]    Navigate to cart and verify its heading.
    Click Element    css=.shopping_cart_link
    Wait Until Keyword Succeeds    10s    500ms    Location Should Contain    cart.html
    Element Text Should Be    css=.title    Your Cart
