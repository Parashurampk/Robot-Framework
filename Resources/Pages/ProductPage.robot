*** Keywords ***

Add Product To Cart
    Click Element    ${BTN_ADD_TO_CART}

Get Product Name
    ${name}=    Get Text    ${LBL_PRODUCT_NAME}
    RETURN    ${name}

Get Product Price
    ${price}=    Get Text    ${LBL_PRODUCT_PRICE}
    RETURN    ${price}