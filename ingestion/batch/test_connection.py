
import os
import psycopg
from dotenv import load_dotenv

# Load database configuration
load_dotenv()

DB_CONFIG = {
    "host": os.getenv("DB_HOST"),
    "port": os.getenv("DB_PORT"),
    "dbname": os.getenv("DB_NAME"),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
}

def connect_to_database():

    try:
        with psycopg.connect(**DB_CONFIG) as conn:

            with conn.cursor() as cursor:

                cursor.execute("""
                    SELECT
                        table_name
                    FROM information_schema.tables
                    WHERE table_schema = 'public'
                    ORDER BY table_name;
                """)

                tables = cursor.fetchall()

                print("Successfully connected to PostgreSQL!")
                print("\nAvailable tables:")

                for table in tables:
                    print(table[0])

                cursor.execute("""
                    SELECT COUNT(*)
                    FROM customers;
                """)

                customer_count = cursor.fetchone()[0]

                print(
                    f"\nCustomer records: {customer_count}"
                )

    except Exception as error:
        print(f"Database connection failed: {error}")


if __name__ == "__main__":
    connect_to_database()
