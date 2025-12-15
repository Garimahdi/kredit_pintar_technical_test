import pandas as pd
import numpy as np
import gspread
from gspread_dataframe import set_with_dataframe
from google.oauth2.service_account import Credentials
from google_auth_oauthlib.flow import InstalledAppFlow, Flow
from google.auth.transport.requests import Request
from pydrive.auth import GoogleAuth
from pydrive.drive import GoogleDrive

class gSheetImporter:
    scopes = ['https://www.googleapis.com/auth/spreadsheets', 'https://www.googleapis.com/auth/drive']
    def __init__(self, jsonKey, gsKey):
        self.jsonKey = jsonKey
        self.gsKey = gsKey
        self.accGs = None
        
    def access(self):
        creds = Credentials.from_service_account_file(self.jsonKey, scopes=self.scopes)
        gc = gspread.authorize(creds)
        gAuth = GoogleAuth()
        gDrive = GoogleDrive(gAuth)
        gs = gc.open_by_key(self.gsKey)
        self.accGs = gs
        
    def gsConv(self, sheetName):
        df_gs = self.accGs.worksheet(sheetName)
        getRec = df_gs.get_all_records()
        df = pd.DataFrame(getRec)
        return df