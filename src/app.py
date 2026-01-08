import os
from dotenv import load_dotenv
from sqlalchemy import create_engine
import pandas as pd

# Load environment variables
load_dotenv()

# Read DB path from environment variable
DB_PATH = os.getenv("DB_PATH", "./data/database.db")  # fallback to default
DB_URL = f"sqlite:///{DB_PATH}"


# Connect to the existing SQLite database
def connect():
    try:
        engine = create_engine(DB_URL)
        engine.connect()
        print("✅ Connected to existing SQLite database.")
        return engine
    except Exception as e:
        print(f"❌ Error connecting to database: {e}")
        return None


# Run student-defined queries from queries.sql
def run_queries_from_file(engine, filepath):
    try:
        with open(filepath, "r", encoding="utf-8") as file:
            content = file.read()

        # Split by semicolon; each chunk is a "query"
        queries = [q.strip() for q in content.split(";") if q.strip()]

        for i, query in enumerate(queries, start=0):
            # Skip if it's just a comment or has no alphanumeric content
            if query.startswith("--") or not any(c.isalnum() for c in query):
                continue

            print(f"\n🔎 Query {i}:\n{query}")

            try:
                # Detect query type (simple but effective)
                first_word = query.lstrip().split()[0].upper()

                if first_word in ("SELECT", "PRAGMA", "WITH"):
                    df = pd.read_sql(query, con=engine)
                    print(df)
                else:
                    # INSERT / UPDATE / DELETE / CREATE / ALTER / DROP
                    # Use a transaction that auto-commits if OK, rolls back if error
                    with engine.begin() as conn:
                        result = conn.exec_driver_sql(query)
                        print(f"✅ OK. Rows affected: {result.rowcount}")

            except Exception as e:
                print(f"❌ Error in Query {i}: {e}")

    except Exception as e:
        print(f"❌ Error processing queries from {filepath}: {e}")


# Entry point
if __name__ == "__main__":
    engine = connect()
    if engine:
        run_queries_from_file(engine, "./src/sql/queries.sql")