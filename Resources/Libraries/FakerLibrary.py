from faker import Faker

class FakerLibrary:

    def __init__(self):
        self.fake = Faker()


    def get_first_name(self):
        return self.fake.first_name()


    def get_last_name(self):
        return self.fake.last_name()


    def get_email(self):
        return self.fake.email()


    def get_phone_number(self):
        return self.fake.phone_number()


    def get_password(self):
        return "Test@12345"