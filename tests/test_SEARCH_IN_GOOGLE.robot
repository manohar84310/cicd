*** Settings ***
Library    AppiumLibrary

*** Variables ***
${REMOTE_URL}         http://localhost:4723
${PLATFORM_NAME}      Android
${AUTOMATION_NAME}    UiAutomator2
${DEVICE_NAME}        POCO X6 Neo 5G

# Settings app
${SETTINGS_PACKAGE}     com.android.settings
${SETTINGS_ACTIVITY}    com.android.settings.MainSettings

${XPATH_MOBILE_NETWORKS}     //android.widget.TextView[@resource-id="android:id/title" and @text="Mobile networks"]
${XPATH_MOBILE_DATA_TOGGLE}  //android.widget.CheckBox[@resource-id="android:id/checkbox"]

# Google app
${APP_PACKAGE2}   com.google.android.googlequicksearchbox
${APP_ACTIVITY2}  com.google.android.googlequicksearchbox.SearchActivity
${BAAPD_ES}       //android.widget.FrameLayout[@resource-id="com.google.android.googlequicksearchbox:id/googleapp_ghost_view_container"]


*** Test Cases ***
Search BAAPD Engineering Solutions In Google
    

    # Step 1: Check Mobile Data
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    automationName=${AUTOMATION_NAME}    deviceName=${DEVICE_NAME}    appPackage=${SETTINGS_PACKAGE}    appActivity=${SETTINGS_ACTIVITY}
    Wait Until Element Is Visible    ${XPATH_MOBILE_NETWORKS}    10s
    Click Element    ${XPATH_MOBILE_NETWORKS}
    Wait Until Element Is Visible    ${XPATH_MOBILE_DATA_TOGGLE}    10s
    ${state}=    Get Element Attribute    ${XPATH_MOBILE_DATA_TOGGLE}    checked
    Run Keyword If    '${state}' == 'false'    Click Element    ${XPATH_MOBILE_DATA_TOGGLE}
    Close Application

    # Step 2: Open Google app
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    automationName=${AUTOMATION_NAME}    deviceName=${DEVICE_NAME}    appPackage=${APP_PACKAGE2}    appActivity=${APP_ACTIVITY2}
    Sleep    1s

    # Step 3: Search BAAPD Engineering Solutions
    Wait Until Element Is Visible    xpath=//android.view.View[@resource-id="googleapp_facade_search_box"]/android.widget.Button    5s
    Click Element    xpath=//android.view.View[@resource-id="googleapp_facade_search_box"]/android.widget.Button
    Wait Until Element Is Visible    xpath=//android.widget.EditText    5s
    Input Text    xpath=//android.widget.EditText    BAAPD Engineering Solutions
    Press Keycode    66    # Enter key
    Sleep    1s
    Wait Until Element Is Visible    ${BAAPD_ES}    20s
    Click Element    ${BAAPD_ES}

    [Teardown]    Close Application
