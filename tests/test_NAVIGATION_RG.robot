*** Settings ***
Library    AppiumLibrary

*** Variables ***
${REMOTE_URL}           http://localhost:4723
${PLATFORM_NAME}        Android
${PLATFORM_VERSION}     15
${DEVICE_NAME}          POCO X6 Neo 5G
${AUTOMATION_NAME}      UiAutomator2

# Settings app
${SETTINGS_PACKAGE}     com.android.settings
${SETTINGS_ACTIVITY}    com.android.settings.MainSettings

${XPATH_MOBILE_NETWORKS}     //android.widget.TextView[@resource-id="android:id/title" and @text="Mobile networks"]
${XPATH_MOBILE_DATA_TOGGLE}  //android.widget.CheckBox[@resource-id="android:id/checkbox"]

# Google Maps
${MAPS_PACKAGE}         com.google.android.apps.maps
${MAPS_ACTIVITY}        com.google.android.maps.MapsActivity

${SEARCH_BAR_XPATH}     //android.widget.TextView[@text="Search here"]
${SEARCH_INPUT_XPATH}   //android.widget.EditText[@resource-id="com.google.android.apps.maps:id/search_omnibox_edit_text"]
${SEARCH_TEXT}          BAAPD Engineering Solutions
${DIRECTION_BUTTON}     //android.support.v7.widget.RecyclerView[@resource-id="com.google.android.apps.maps:id/recycler_view"][1]/android.widget.LinearLayout
${CHOOSE_START_LOCATION}    //android.widget.TextView[@content-desc="Choose start location"]
${TAP_ON_LOCATION}    	//android.widget.TextView[@text="Your location"] 
${WHILE_USING_THE_APP}    	//android.widget.Button[@resource-id="com.android.permissioncontroller:id/permission_allow_foreground_only_button"]
${START_BUTTON}    	//android.view.View[@content-desc="Start"]
${ALLOW_BUTTON}    	//android.view.View[@content-desc="Allow"]
${NOTIFICATION_ALLOW_BUTTON}    	//android.widget.Button[@resource-id="com.android.permissioncontroller:id/permission_allow_button"]
${DISMISS_BUTTON}    //android.view.View[@content-desc="Dismiss"]

*** Test Cases ***
Search Location In Maps 
    

    # Step 1: Open Settings to check Mobile Data
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    platformVersion=${PLATFORM_VERSION}
    ...    deviceName=${DEVICE_NAME}
    ...    automationName=${AUTOMATION_NAME}
    ...    appPackage=${SETTINGS_PACKAGE}
    ...    appActivity=${SETTINGS_ACTIVITY}

    Wait Until Element Is Visible    ${XPATH_MOBILE_NETWORKS}    10s
    Click Element    ${XPATH_MOBILE_NETWORKS}

    Wait Until Element Is Visible    ${XPATH_MOBILE_DATA_TOGGLE}    10s
    ${state}=    Get Element Attribute    ${XPATH_MOBILE_DATA_TOGGLE}    checked
    Log To Console    Mobile data current state: ${state}

    Run Keyword If    '${state}' == 'false'    Click Element    ${XPATH_MOBILE_DATA_TOGGLE}

    Close Application

    # Step 2: Open Google Maps and search
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    platformVersion=${PLATFORM_VERSION}
    ...    deviceName=${DEVICE_NAME}
    ...    automationName=${AUTOMATION_NAME}
    ...    appPackage=${MAPS_PACKAGE}
    ...    appActivity=${MAPS_ACTIVITY}

    Sleep    3s
    Wait Until Element Is Visible    ${SEARCH_BAR_XPATH}    20s
    Click Element    ${SEARCH_BAR_XPATH}

    Wait Until Element Is Visible    ${SEARCH_INPUT_XPATH}    20s
    Input Text    ${SEARCH_INPUT_XPATH}    ${SEARCH_TEXT}
    Press Keycode    66    # Enter key

    Sleep    3s
    Wait Until Element Is Visible    ${DIRECTION_BUTTON}    20s
    Click Element    ${DIRECTION_BUTTON}

    Sleep    3s
    Wait Until Element Is Visible    ${CHOOSE_START_LOCATION}    20s
    Click Element    ${CHOOSE_START_LOCATION}



    Sleep    3s
    Wait Until Element Is Visible    ${TAP_ON_LOCATION}    20s
    Click Element    ${TAP_ON_LOCATION}

    Sleep    3s
    Wait Until Element Is Visible    ${WHILE_USING_THE_APP}    20s
    Click Element    ${WHILE_USING_THE_APP}

    Sleep    3s
    Wait Until Element Is Visible    ${START_BUTTON}    20s
    Click Element    ${START_BUTTON}

    Sleep    3s
    Wait Until Element Is Visible    ${ALLOW_BUTTON}    20s
    Click Element    ${ALLOW_BUTTON}

    Sleep    3s
    Wait Until Element Is Visible    ${NOTIFICATION_ALLOW_BUTTON}    20s
    Click Element    ${NOTIFICATION_ALLOW_BUTTON}

    
    Sleep    3s
    Wait Until Element Is Visible    ${DISMISS_BUTTON}    20s
    Click Element    ${DISMISS_BUTTON}


    Sleep    5s
    [Teardown]    Close Application
    

