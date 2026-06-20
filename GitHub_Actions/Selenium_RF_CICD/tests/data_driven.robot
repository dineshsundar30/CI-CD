*** Settings ***
Resource    ../resources/page_objects/LandingPage.robot
Resource    ../resources/page_objects/CheckoutPage.robot
Resource    ../resources/common/common.robot

Test Setup       Setup Browser
Test Teardown    Teardown Browser
Test Template    Search and Add To Cart

*** Test Cases ***    PRODUCT
Add Brocolli       Brocolli
Add Cauliflower     Cauliflower
Add Apple           Apple

*** Keywords ***
Search and Add To Cart
    [Arguments]    ${product}
    LandingPage.Search For Product    ${product}
    LandingPage.Add Product To Cart    ${product}
    LandingPage.Go To Cart
    ${total}=    CheckoutPage.Get Total Amount
    Should Be True    ${total} > 0
