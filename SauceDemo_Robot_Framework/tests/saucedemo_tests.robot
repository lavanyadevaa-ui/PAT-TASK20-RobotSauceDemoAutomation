*** Settings ***
Documentation     Task 20: keyword-driven SauceDemo acceptance checks.
Resource          ../resources/common.resource
Resource          ../resources/login.resource
Resource          ../resources/inventory.resource
Resource          ../resources/cart.resource
Resource          ../resources/checkout.resource
Test Setup        Open SauceDemo
Test Teardown     Close SauceDemo

*** Test Cases ***
TC01 Valid User Can Login And See Products
    [Documentation]    Valid credentials must lead to the Products page.
    [Tags]    login    positive    tc01
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Products Page Should Be Displayed

TC02 Invalid User Receives Error Message
    [Documentation]    Invalid credentials must show a suitable error.
    [Tags]    login    negative    tc02
    Login With Credentials    ${INVALID_USERNAME}    ${INVALID_PASSWORD}
    Invalid Login Error Should Be Displayed

TC03 Logged In User Can Add One Product To Cart
    [Documentation]    Add a single product and verify name and quantity in cart.
    [Tags]    cart    positive    tc03
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Products Page Should Be Displayed
    Add Product To Cart    ${PRODUCT_1_ID}
    Cart Badge Should Show    1
    Open Shopping Cart
    Cart Product Count Should Be    1
    Cart Should Contain Product With Quantity    ${PRODUCT_1}    1

TC04 Two Cart Products Appear With Correct Checkout Quantities
    [Documentation]    Add two different items; verify both in checkout overview.
    [Tags]    checkout    positive    tc04
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Products Page Should Be Displayed
    Add Product To Cart    ${PRODUCT_1_ID}
    Add Product To Cart    ${PRODUCT_2_ID}
    Cart Badge Should Show    2
    Open Shopping Cart
    Cart Product Count Should Be    2
    Cart Should Contain Product With Quantity    ${PRODUCT_1}    1
    Cart Should Contain Product With Quantity    ${PRODUCT_2}    1
    Proceed To Checkout
    Enter Checkout Information    ${FIRST_NAME}    ${LAST_NAME}    ${POSTAL_CODE}
    Checkout Overview Product Count Should Be    2
    Checkout Overview Should Contain Product With Quantity    ${PRODUCT_1}    1
    Checkout Overview Should Contain Product With Quantity    ${PRODUCT_2}    1
