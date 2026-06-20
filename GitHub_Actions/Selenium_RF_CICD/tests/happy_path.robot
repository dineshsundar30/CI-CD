*** Settings ***
Resource    ../resources/page_objects/LandingPage.robot
Resource    ../resources/page_objects/CheckoutPage.robot
Resource    ../resources/page_objects/FinalPage.robot
Resource    ../resources/common/common.robot

Test Setup       Setup Browser
Test Teardown    Teardown Browser

*** Test Cases ***
Verify End To End Purchase Flow
    [Documentation]    Verify searching, adding to cart, and placing order.
    LandingPage.Search For Product    Cucumber
    LandingPage.Add Product To Cart    Cucumber
    LandingPage.Go To Cart
    
    ${total}=    CheckoutPage.Get Total Amount
    Log    Total amount before order: ${total}
    Should Be True    ${total} > 0
    
    CheckoutPage.Place Order
    FinalPage.Select Country And Agree    India
    FinalPage.Verify Order Success
