import os
import pandas as pd
import psycopg2 
from psycopg2 import OperationalError
from sqlalchemy import create_engine, text
from dotenv import load_dotenv

from db import get_engine

engine = get_engine()

# Function for tables creation 
def create_tables():    
    with engine.connect() as conn:
        conn.execute(text("""
            CREATE TABLE IF NOT EXISTS carmodel (
                model_id INT PRIMARY KEY,
                brand_name VARCHAR(50) NOT NULL,
                model_name VARCHAR(50) NOT NULL
            );

            CREATE TABLE IF NOT EXISTS sales (
                sales_id SERIAL PRIMARY KEY,
                model_id INT REFERENCES carmodel(model_id) ON DELETE SET NULL,
                year INT NOT NULL,
                units_sold INT NOT NULL
            );

            CREATE TABLE IF NOT EXISTS price (
                price_id SERIAL PRIMARY KEY,
                model_id INT REFERENCES carmodel(model_id) ON DELETE SET NULL,
                year INT NOT NULL,
                entry_level_price INT NOT NULL
            );

            CREATE TABLE IF NOT EXISTS trim (
                trim_id SERIAL PRIMARY KEY,
                model_id INT REFERENCES carmodel(model_id) ON DELETE CASCADE,
                trim_name VARCHAR(50) NOT NULL,
                engine_type VARCHAR(50) NOT NULL,
                engine_size VARCHAR(50) NOT NULL,
                selling_price INT NOT NULL
            );

            CREATE TABLE IF NOT EXISTS advertisement (
                ad_id SERIAL PRIMARY KEY,
                model_id INT REFERENCES carmodel(model_id) ON DELETE CASCADE,
                adv_year INT NOT NULL,
                adv_month INT NOT NULL,
                adv_date TIMESTAMP NOT NULL,
                body_type VARCHAR(50) NOT NULL,
                fuel_type VARCHAR(50) NOT NULL,
                used_new VARCHAR(20) NOT NULL,
                adv_price INT NOT NULL
            );
        """))
        print("All tables created or confirmed")


# Function to load CSVs into tables
def load_csv_files():
    csv_folder = os.path.join(os.getcwd(), 'new_datasets')

    table_map = {
        'carmodel': 'carmodel',
        'sales': 'sales',
        'price': 'price',
        'trim': 'trim',
        'advertisement': 'advertisement'
    }

    for csv_file in sorted(os.listdir(csv_folder)):
        if csv_file.endswith('.csv'):
            table_key = csv_file.replace('.csv', '')
            if table_key in table_map:
                table_name = table_map[table_key]
                file_path = os.path.join(csv_folder, csv_file)

                try:
                    df = pd.read_csv(file_path)
                    df.to_sql(table_name, engine, if_exists='append', index=False)
                    print(f"✅ Inserted {len(df)} records into '{table_name}' from {csv_file}")
                except Exception as e:
                    print(f"❌ Error inserting '{csv_file}': {e}")

if __name__ == "__main__":
    create_tables()
    load_csv_files()