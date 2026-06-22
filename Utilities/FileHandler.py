import json



class FileHandler:


    def read_json(self,file):

        with open(file) as f:

            return json.load(f)