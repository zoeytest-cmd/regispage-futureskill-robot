*** Settings ***
Library    SeleniumLibrary
resource   commonkeywords.robot

*** Keywords ***

user open future sikll page
    Wait until element is ready then click element  xpath=//button[text()='สมัครสมาชิก']



user fill register form with valid data
    [Arguments]    ${email}    ${firstName}    ${lastName}    ${phone}    ${password}
    # commonkeywords.Wait until element is ready then click element    xpath=//button[text()='สมัครสมาชิก']
    commonkeywords.Wait until element is ready then input text       name=email                ${email}    
    commonkeywords.Wait until element is ready then input text       name=firstName            ${firstName}
    commonkeywords.Wait until element is ready then input text       name=lastName             ${lastName}
    commonkeywords.Wait until element is ready then input text       name=phoneNumber          ${phone}
    commonkeywords.Wait until element is ready then input text       name=newPassword          ${password} 
    commonkeywords.Wait until element is ready then input text       name=confirmPassword      ${password}    
    commonkeywords.Wait until element is ready then click element    name=consent


user submit register form
    Wait until element is ready then click element                   xpath=//button[text()="สมัครสมาชิก"]

future skill hould display otp verification page 
    Wait until page contains element then verify text                ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์


Close ads popup
    Sleep    2s
    Run Keyword And Ignore Error
    ...    Execute Javascript
    ...    var btn=document.querySelector("[data-element='close-button']"); if(btn){btn.click();}
    Execute Javascript
    ...    document.evaluate("//button[text()='สมัครสมาชิก']", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click();






