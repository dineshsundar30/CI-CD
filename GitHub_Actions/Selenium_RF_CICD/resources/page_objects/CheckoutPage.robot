*** Settings ***
Library    SeleniumLibrary
Resource   ../common/common.robot

*** Variables ***
${PROMO_CODE_INPUT}    css:input.promoCode
${PROMO_APPLY_BTN}     css:button.promoBtn
${PROMO_INFO_MSG}      css:span.promoInfo
${PLACE_ORDER_BTN}     xpath://button[text()='Place Order']
${TOTAL_AMOUNT}        css:span.totAmt

*** Keywords ***
Apply Promo Code
    [Arguments]    ${promo_code}
    Wait And Input Text    ${PROMO_CODE_INPUT}    ${promo_code}
    Wait And Click    ${PROMO_APPLY_BTN}

Verify Promo Message
    [Arguments]    ${expected_msg}
    Wait Until Element Is Visible    ${PROMO_INFO_MSG}    timeout=10s
    Element Should Contain    ${PROMO_INFO_MSG}    ${expected_msg}

Place Order
    Wait And Click    ${PLACE_ORDER_BTN}

Get Total Amount
    ${amount}=    Get Text    ${TOTAL_AMOUNT}
    RETURN    ${amount}
