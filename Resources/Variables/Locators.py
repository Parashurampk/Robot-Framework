# Login Page
LINK_MY_ACCOUNT = "//span[normalize-space()='My Account']"
LINK_LOGIN = "//a[normalize-space()='Login']"
TXT_EMAIL = "//input[@id='input-email']"
TXT_PASSWORD = "//input[@id='input-password']"
BTN_LOGIN = "//input[@value='Login']"

# Register Page
LINK_REGISTER = "//a[normalize-space()='Register']"
TXT_FIRSTNAME = "//input[@id='input-firstname']"
TXT_LASTNAME = "//input[@id='input-lastname']"
TXT_REGISTER_EMAIL = "//input[@id='input-email']"
TXT_TELEPHONE = "//input[@id='input-telephone']"
TXT_REGISTER_PASSWORD = "//input[@id='input-password']"
TXT_CONFIRM_PASSWORD = "//input[@id='input-confirm']"

RADIO_NEWSLETTER_NO = "//input[@value='0']"
CHK_PRIVACY_POLICY = "//input[@name='agree']"
BTN_CONTINUE = "//input[@value='Continue']"
MSG_ACCOUNT_CREATED = "//h1[text()='Your Account Has Been Created!']"

# Search Page
TXT_SEARCH = "name=search"
BTN_SEARCH = "css=.btn.btn-default.btn-lg"

PRODUCT_NAMES = "//div[@class='product-thumb']//h4/a"
PRODUCT_PRICES = "//div[@class='product-thumb']//p[@class='price']"

ADD_TO_CART_BUTTONS = "//button[contains(@onclick,'cart.add')]"
SEARCH_PRODUCTS = "//div[contains(@class,'product-thumb')]"
NO_PRODUCT_MESSAGE = "//p[contains(text(),'There is no product that matches the search criteria')]"

# Home Page
BTN_CURRENCY = "//form[@id='form-currency']//button"
BTN_EURO = "//button[@name='EUR']"
BTN_POUND = "//button[@name='GBP']"
BTN_DOLLAR = "//button[@name='USD']"
SHOPPING_CART = "//span[text()='Shopping Cart']"

#menu Items
MENU_ITEMS = "xpath=//ul[@class='nav navbar-nav']/li/a"

# Login Page Right Menu
ACCOUNT_MENU_ITEMS = "xpath=//div[@class='list-group']/a"

# Product Listing Page
PRODUCTS = "//div[@class='caption']/h4/a"
SORT_DROPDOWN = "//select[@id='input-sort']"
ALL_CATEGORIES = "xpath=//select[@name='category_id']"

# Broken Links / Images
BROKEN_LINKS = "//a[@href]"
BROKEN_IMAGES = "//img"
LOGO="xpath=//img[@title='Your Store']"

# Footer Links
FOOTER_LINKS = "//footer//a"

# Navigation Menu
TOP_MENU_ITEMS = "//ul[contains(@class,'nav')]//a"

# Product Comparison
COMPARE_BUTTONS = "//button[contains(@onclick,'compare.add')]"

# Wishlist
WISHLIST_BUTTONS = "//button[contains(@onclick,'wishlist.add')]"

