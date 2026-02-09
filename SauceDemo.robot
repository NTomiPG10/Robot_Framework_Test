*** Settings ***
Library    Selenium2Library

*** Test Cases ***
Open Sauce Demo webpage
    Open Browser    https://www.saucedemo.com/    browser=Firefox
    Close Browser

Login with valid credentials
    Open Browser    https://www.saucedemo.com/    browser=Firefox
    #Input Text    //*[@id="user-name"]    standard_user
    Input Text    id=user-name    standard_user
    Input Password    id=password    secret_sauce
    Click Button    id=login-button
    Page Should Contain Element     //*[@id="shopping_cart_container"]/a
    Sleep    2s
    Close Browser

Login with standard_user wrong password
    Open Browser    https://www.saucedemo.com/    browser=Firefox
    #Input Text    //*[@id="user-name"]    standard_user
    Input Text    id=user-name    standard_user
    Input Password    id=password    sacret_sauce
    Click Button    id=login-button
    Page Should Contain Element    //*[@id="login_button_container"]/div/form/div[3]
    Page Should Contain    Username and password do not match any user in this service
    Sleep    2s
    # Close Browser

Login with wrong username and valid password
    Open Browser    https://www.saucedemo.com/    browser=Firefox
    #Input Text    //*[@id="user-name"]    standard_user
    Input Text    id=user-name    stendard_user
    Input Password    id=password    secret_sauce
    Click Button    id=login-button
    Page Should Contain Element    //*[@id="login_button_container"]/div/form/div[3]
    Page Should Contain    Username and password do not match any user in this service
    Sleep    2s
    # Close Browser

Login without username
    Open Browser    https://www.saucedemo.com/    browser=Firefox
    #Input Text    //*[@id="user-name"]    standard_user
    Input Text    id=user-name    {EMPTY}
    Input Password    id=password    secret_sauce
    Click Button    id=login-button
    Page Should Contain Element    //*[@id="login_button_container"]/div/form/div[3]
    Page Should Contain    Username and password do not match any user in this service
    Sleep    2s
    # Close Browser

Login without password
    Open Browser    https://www.saucedemo.com/    browser=Firefox
    #Input Text    //*[@id="user-name"]    standard_user
    Input Text    id=user-name    standard_user
    Input Password    id=password    {EMPTY}
    Click Button    id=login-button
    Page Should Contain Element    //*[@id="login_button_container"]/div/form/div[3]
    Page Should Contain    Username and password do not match any user in this service
    Sleep    2s
    # Close Browser