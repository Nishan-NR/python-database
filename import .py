from sqlalchemy import create_engine 
from dotenv import load_dotenv
import os
import pandas as pd


load_dotenv()

host = os.getenv("DB_HOST")
user = os.getenv("DB_USER")
password = os.getenv("DB_PASSWORD")
database = os.getenv("DB_NAME")


engine = create_engine(f'mysql+mysqlconnector://{user}:{password}@{host}/{database}')
conn = engine.connect()

def db_connection():
    try:
        conn = engine.connect()
        print("Successfully connected to the database.")
        return conn
    except Exception as e:
        print("Error while connecting to the database:", e)
        return None
    


csv_folder = "./dataset"

def import_csv_to_mysql(csv_folder):
    for file in os.listdir(csv_folder):
        if file.endswith(".csv"):
            table_name = os.path.splitext(file)[0].replace(" ", "_")
            df = pd.read_csv(os.path.join(csv_folder, file))

            print(f"Loading data from '{file}' into table '{table_name}'...")

            df.to_sql(
        
            name=table_name,
            con=engine,
            if_exists="replace",   # replace table if it exists
            index=False            )

            print(f"Data loaded successfully into table '{table_name}'")
            
db_connection()

import_csv_to_mysql(csv_folder)

