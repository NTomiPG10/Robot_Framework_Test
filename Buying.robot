*** Settings ***
Library    Selenium2Library

*** Test Cases ***
Buy product and complete checkout
    Open Browser    https://www.saucedemo.com/    browser=Firefox
    Input Text    id=user-name    standard_user
    Input Password    id=password    secret_sauce
    Sleep    2s
    Click Button    id=login-button
    Page Should Contain Element     //*[@id="shopping_cart_container"]/a
    Sleep    2s
    Click Button    //*[@id="add-to-cart-sauce-labs-backpack"]
    Sleep    2s
    Click Link    //*[@id="shopping_cart_container"]/a
    Sleep    2s
    Click Button    //*[@id="checkout"]
    Input Text    //*[@id="first-name"]     Nagy
    Input Text    //*[@id="last-name"]      Tamás
    Input Text    //*[@id="postal-code"]     12345
    Sleep    2s
    Click Button     //*[@id="continue"]
    Page Should Contain Element     //*[@id="checkout_summary_container"]/div/div[2]/div[7]
    Click Button     //*[@id="finish"]
    Page Should Contain Element     //*[@id="checkout_complete_container"]/h2
    Page Should Contain    Thank you for your order!
    Sleep    3s
    Close Browser