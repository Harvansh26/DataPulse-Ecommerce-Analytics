
import os
import pandas as pd
from pathlib import Path
from dotenv import load_dotenv
from sqlalchemy import create_engine, text 
from sqlalchemy.engine import URL

load_dotenv(Path(__file__).resolve().parents[1] / ".env")

data_path = Path(__file__).resolve().parents[1] / "data" / "raw"

db_url = URL.create(
    drivername="postgresql+psycopg2",
    username=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"),
    host=os.getenv("DB_HOST"),
    port=int(os.getenv("DB_PORT")),
    database=os.getenv("DB_NAME")
)

engine = create_engine(db_url)

with engine.begin() as connection:
    connection.execute(text("CREATE SCHEMA IF NOT EXISTS raw"))

csv_files = list(data_path.glob("*.csv"))

if not csv_files:
    raise FileNotFoundError("No CSV files found in data/raw")

for file in csv_files:
    table_name = file.stem

    print(f"\nLoading: {file.name}")

    df = pd.read_csv(file)

    df.to_sql(
        name=table_name,
        con=engine,
        schema="raw",
        if_exists="replace",
        index=False,
        chunksize=5000,
        method="multi"
    )

    print(f"Rows loaded: {len(df)}")
    print(f"Table created: raw.{table_name}")

print("\nAll CSV files loaded successfully.")

engine.dispose()
