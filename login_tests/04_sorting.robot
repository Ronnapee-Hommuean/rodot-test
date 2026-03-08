*** Settings ***
Documentation     Sauce Demo Automation Test Suite - Sorting & Filtering Tests
Library           SeleniumLibrary
Library           Collections
Resource          resources/keywords.robot
Resource          resources/variables.robot

Suite Setup       Open Browser To Login Page And Login With Valid Credentials
Suite Teardown    Close Browser


*** Test Cases ***

TC_24_Sort_Products_By_Name_A_To_Z
    [Documentation]    Test sorting products by name (A to Z)
    [Tags]    sorting    filtering    smoke
    Select Sort Option By Value    az
    Product Names Should Be Sorted In Ascending Order
    Verify Current Sort Display    Name (A to Z)


TC_25_Sort_Products_By_Name_Z_To_A
    [Documentation]    Test sorting products by name (Z to A)
    [Tags]    sorting    filtering    smoke
    Select Sort Option By Value    za
    Product Names Should Be Sorted In Descending Order
    Verify Current Sort Display    Name (Z to A)


TC_26_Sort_Products_By_Price_Low_To_High
    [Documentation]    Test sorting products by price (low to high)
    [Tags]    sorting    filtering    smoke
    Select Sort Option By Value    lohi
    Product Prices Should Be Sorted In Ascending Order
    Verify Current Sort Display    Price (low to high)


TC_27_Sort_Products_By_Price_High_To_Low
    [Documentation]    Test sorting products by price (high to low)
    [Tags]    sorting    filtering    smoke
    Select Sort Option By Value    hilo
    Product Prices Should Be Sorted In Descending Order
    Verify Current Sort Display    Price (high to low)


TC_28_Default_Sort_Order
    [Documentation]    Test the default sort order of products
    [Tags]    sorting    product
    Default Product Order Should Be Displayed
    Verify Current Sort Display    Name (A to Z)


TC_29_Sort_Options_Available
    [Documentation]    Test that all 4 sort options are available in dropdown
    [Tags]    sorting    ui
    Sort Options Should Be Available    4
    Dropdown Should Contain Options
    ...    Name (A to Z)
    ...    Name (Z to A)
    ...    Price (low to high)
    ...    Price (high to low)


TC_30_Switch_Between_Sort_Options
    [Documentation]    Test switching between different sort options
    [Tags]    sorting    filtering
    Select Sort Option By Value    az
    Product Names Should Be Sorted In Ascending Order
    Sleep    1s
    Select Sort Option By Value    hilo
    Product Prices Should Be Sorted In Descending Order
    Sleep    1s
    Select Sort Option By Value    lohi
    Product Prices Should Be Sorted In Ascending Order
    Sleep    1s
    Select Sort Option By Value    za
    Product Names Should Be Sorted In Descending Order


TC_31_Sort_Persists_After_Page_Refresh
    [Documentation]    Test that sort order persists after page refresh
    [Tags]    sorting    navigation
    Select Sort Option By Value    hilo
    Product Prices Should Be Sorted In Descending Order
    Reload Page
    Wait Until Page Contains Element    xpath=//div[@class='inventory_container']    timeout=10s
    Product Prices Should Be Sorted In Descending Order


TC_32_Sort_Works_With_Added_Items
    [Documentation]    Test sorting works correctly with items added to cart
    [Tags]    sorting    shopping
    Add Product To Cart    sauce-labs-backpack
    Select Sort Option By Value    lohi
    Product Prices Should Be Sorted In Ascending Order
    Cart Badge Count Should Be    1
    Remove Product From Cart    sauce-labs-backpack


TC_33_Sort_With_Multiple_Items_In_Cart
    [Documentation]    Test sorting when multiple items are in cart
    [Tags]    sorting    shopping
    Add Product To Cart    sauce-labs-backpack
    Add Product To Cart    sauce-labs-bike-light
    Add Product To Cart    sauce-labs-onesie
    Cart Badge Count Should Be    3
    Select Sort Option By Value    za
    Product Names Should Be Sorted In Descending Order
    Cart Badge Count Should Be    3


TC_34_Product_Count_Matches_Display
    [Documentation]    Test that all products are displayed with correct count
    [Tags]    product    display
    Product Count Should Be    6
    Verify Product Count In All Sort Orders


TC_35_Sort_A_To_Z_Detailed_Verification
    [Documentation]    Detailed verification of A to Z sort
    [Tags]    sorting    verification
    Select Sort Option By Value    az
    ${names}=    Get Product Names
    Log    Product names in A to Z order: ${names}
    Should Be Equal    ${names[0]}    Sauce Labs Backpack
    Should Be Equal    ${names[-1]}    Test.allTheThings() T-Shirt (Red)


TC_36_Sort_Z_To_A_Detailed_Verification
    [Documentation]    Detailed verification of Z to A sort
    [Tags]    sorting    verification
    Select Sort Option By Value    za
    ${names}=    Get Product Names
    Log    Product names in Z to A order: ${names}
    Should Be Equal    ${names[0]}    Test.allTheThings() T-Shirt (Red)


TC_37_Sort_Price_Low_To_High_Detailed_Verification
    [Documentation]    Detailed verification of low to high price sort
    [Tags]    sorting    verification
    Select Sort Option By Value    lohi
    ${prices}=    Get Product Prices
    Log    Product prices in low to high order: ${prices}
    Should Be True    ${prices[0]} < ${prices[-1]}


TC_38_Sort_Price_High_To_Low_Detailed_Verification
    [Documentation]    Detailed verification of high to low price sort
    [Tags]    sorting    verification
    Select Sort Option By Value    hilo
    ${prices}=    Get Product Prices
    Log    Product prices in high to low order: ${prices}
    Should Be True    ${prices[0]} > ${prices[-1]}


TC_39_Sort_Dropdown_Visibility
    [Documentation]    Test that sort dropdown is always visible
    [Tags]    sorting    ui
    Sort Dropdown Should Be Visible
    Click First Product
    Go Back To Products Page
    Sort Dropdown Should Be Visible
