*** Settings ***
Library           SeleniumLibrary
Resource          ../keyword/commonkeywords.robot
Resource          ../keyword/HomePagekeywords.robot
Resource          ../keyword/Regispagekeywords.robot
Variables         ../resources/config/config.yaml
Variables         ../resources/testdata/testdata.yaml
Suite Setup       Open Browser    ${baseUrl}    chrome   
Suite Teardown    Close Browser



*** Test Cases ***
Verify page closure on ads pop-up
    Close ads popup

As user ,I went to register with valid data
    Set Selenium Speed    2s
    # Given user open future sikll page
    When user fill register form with valid data    ${email}    ${firstName}    ${lastName}    ${phone}    ${password}  
    Then user submit register form

As a user, I can register successfully 
    future skill hould display otp verification page
    


