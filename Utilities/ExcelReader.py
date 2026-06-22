import openpyxl



class ExcelReader:


    def read_data(self,file,sheet):

        workbook = openpyxl.load_workbook(file)

        worksheet = workbook[sheet]


        data=[]


        for row in worksheet.iter_rows(values_only=True):

            data.append(row)


        return data