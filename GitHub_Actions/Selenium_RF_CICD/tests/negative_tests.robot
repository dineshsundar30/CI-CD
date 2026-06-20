*** Settings ***
Resource    ../resources/page_objects/LandingPage.robot
Resource    ../resources/page_objects/CheckoutPage.robot
Resource    ../resources/common/common.robot

Test Setup       Setup Browser
Test Teardown    Teardown Browser

*** Test Cases ***
Verify Invalid Promo Code Error
    [Documentation]    Verify that an invalid promo code returns an error message.
    LandingPage.Search For Product    Tomato
    LandingPage.Add Product To Cart    Tomato
    LandingPage.Go To Cart
    
    CheckoutPage.Apply Promo Code    INVALID123
    CheckoutPage.Verify Promo Message    Invalid code ..!
