from robot.api.deco import keyword


class CustomLibrary:

    @keyword
    def generate_username(self):

        return "testuser@gmail.com"

    @keyword
    def generate_password(self):

        return "Password123"


