import pymysql
from Resources.Variables.Config import HOST, PORT, USERNAME, PASSWORD, DATABASE

class DatabaseLibrary:

    def connect_database(self):
        connection = pymysql.connect(
            host=HOST,
            port=PORT,
            user=USERNAME,
            password=PASSWORD,
            database=DATABASE
        )
        return connection

    def execute_query(self, query):
        conn = self.connect_database()
        cursor = conn.cursor()
        cursor.execute(query)
        data = cursor.fetchall()
        conn.close()
        return data