*** Settings ***
Library    SeleniumLibrary
Resource   ../common/common.robot

*** Variables ***
${SEARCH_BOX}        css:input.search-keyword
${PRODUCT_NAME}      css:h4.product-name
${ADD_TO_CART_BTN}   xpath://button[text()='ADD TO CART']
${CART_ICON}         css:a.cart-icon
${PROCEED_BTN}       xpath://button[text()='PROCEED TO CHECKOUT']

*** Keywords ***
Search For Product
    [Arguments]    ${product}
    Wait And Input Text    ${SEARCH_BOX}    ${product}
    # Wait until the specific product name is visible to ensure filtering is complete
    Wait Until Element Is Visible    xpath://h4[contains(text(),'${product}')]    timeout=5s

Add Product To Cart
    [Arguments]    ${product_name}
    ${locator}=    Set Variable    xpath://h4[contains(text(),'${product_name}')]/..//button[text()='ADD TO CART']
    Wait And Click    ${locator}
    # Optional: Verify text changes to 'ADDED' or similar if site behaves that way

Go To Cart
    Wait Until Element Is Visible    ${CART_ICON}
    Click Element    ${CART_ICON}
    # Wait for the dropdown and then click proceed
    Wait Until Element Is Visible    ${PROCEED_BTN}    timeout=5s
    Click Element    ${PROCEED_BTN}
