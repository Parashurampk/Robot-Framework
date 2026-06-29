from Environment import *

ENV = "UAT"

if ENV == "QA":
    URL = QA_URL

elif ENV == "UAT":
    URL = UAT_URL

elif ENV == "PROD":
    URL = PROD_URL

BROWSER = "chrome"
email = "walikindipk@gmail.com"
password = "Happy"


firstName = "Parashuram"
lastName = "Walikindi"
emailTxt = "kumar99@gmail.com"
telephone = "9876543210"
passwordTxt = "Happy123"

#Browser commands expected results
BASE_URL = "https://naveenautomationlabs.com/opencart/index.php"
EXPECTED_TITLE = "Your Store"

#DBConfig
HOST = "localhost"
PORT = 3306
DATABASE = "automation"
USERNAME = "root"
PASSWORD = "root"