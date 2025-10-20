import os
import psycopg2 
from psycopg2 import OperationalError
from sqlalchemy import create_engine, text
from dotenv import load_dotenv


# Load environment variables from .env file
load_dotenv()


# Create database engine 
def get_engine():
    # Values from environment variable
    DB_NAME=os.getenv("DB_NAME")
    DB_USER=os.getenv("DB_USER")
    DB_PASSWORD=os.getenv("DB_PASSWORD")
    DB_HOST=os.getenv("DB_HOST")
    DB_PORT=os.getenv("DB_PORT")

    url = f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
    return create_engine(url)
