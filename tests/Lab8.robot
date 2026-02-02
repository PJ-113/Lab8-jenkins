*** Settings ***
Library    SeleniumLibrary
Library    BuiltIn
Suite Setup    Open Browser To Login Page
Suite Teardown    Close All Browsers

*** Test Cases ***
Open KKU Computing Website
    ${title}=    Get Title
    Should Contain    ${title}    วิทยาลัยการคอมพิวเตอร์ มหาวิทยาลัยขอนแก่น

*** Keywords ***
Open Browser To Login Page
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --disable-dev-shm-usage
    Call Method    ${chrome_options}    add_argument    --headless
    Call Method    ${chrome_options}    add_argument    --disable-gpu

    Create Webdriver    Chrome    options=${chrome_options}
    Go To    https://computing.kku.ac.th
