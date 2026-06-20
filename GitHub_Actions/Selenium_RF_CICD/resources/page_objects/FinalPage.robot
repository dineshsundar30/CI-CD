*** Settings ***
Library    SeleniumLibrary
Resource   ../common/common.robot

*** Variables ***
${COUNTRY_SELECT}    css:select
${AGREE_CHK}         css:input.chkAgree
${PROCEED_BTN}       xpath://button[text()='Proceed']
${SUCCESS_MSG}       xpath://span[contains(text(),'Thank you, your order has been placed successfully')]

*** Keywords ***
Select Country And Agree
    [Arguments]    ${country}
    Select From List By Value    ${COUNTRY_SELECT}    ${country}
    Select Checkbox    ${AGREE_CHK}
    Wait And Click    ${PROCEED_BTN}

Verify Order Success
    Wait Until Element Is Visible    ${SUCCESS_MSG}
    Element Should Be Visible    ${SUCCESS_MSG}
