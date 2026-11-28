
import csv
import pyodbc
from pathlib import Path

# ==========================================
# 1. PROJECT CONFIGURATION
# ==========================================

BASE_FOLDER = Path(
    r"C:\Users\chara\Documents\AquaWatch"
)

CSV_FILE = (
    BASE_FOLDER
    / "Data"
    / "Processed"
    / "all_states_combined.csv"
)

SERVER = r"localhost\SQLEXPRESS"
DATABASE = "AquaWatchDB"
TABLE = "all_states_combined"

BATCH_SIZE = 2000


# ==========================================
# 2. CHECK CSV FILE
# ==========================================

print("\n========== AQUAWATCH SQL IMPORT ==========\n")

if not CSV_FILE.exists():
    raise FileNotFoundError(
        f"CSV file not found: {CSV_FILE}"
    )

print("CSV file found:", CSV_FILE)


# ==========================================
# 3. CONNECT TO SQL SERVER
# ==========================================

connection_string = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    "Trusted_Connection=yes;"
    "Encrypt=yes;"
    "TrustServerCertificate=yes;"
)

connection = pyodbc.connect(connection_string)
cursor = connection.cursor()

print("\nConnected to SQL Server successfully.")


try:

    # ======================================
    # 4. READ CSV HEADERS
    # ======================================

    with open(
        CSV_FILE,
        "r",
        encoding="utf-8-sig",
        newline=""
    ) as file:

        reader = csv.DictReader(file)

        headers = reader.fieldnames

        if not headers:
            raise ValueError("CSV header row is missing.")

        if len(headers) != 47:
            raise ValueError(
                f"Expected 47 columns, found {len(headers)}."
            )

        if len(set(headers)) != len(headers):
            raise ValueError("Duplicate column names found.")

        print("CSV columns verified:", len(headers))

        # ==================================
        # 5. CREATE SQL TABLE
        # ==================================

        table_exists = cursor.execute(
            """
            SELECT OBJECT_ID(
                'dbo.all_states_combined',
                'U'
            )
            """
        ).fetchone()[0]

        if table_exists is not None:
            raise RuntimeError(
                "dbo.all_states_combined already exists. "
                "Import stopped to prevent duplicate records."
            )

        column_definitions = ",\n".join(
            f"[{column.replace(']', ']]')}] NVARCHAR(MAX) NULL"
            for column in headers
        )

        create_table_sql = f"""
        CREATE TABLE dbo.all_states_combined
        (
            {column_definitions}
        );
        """

        cursor.execute(create_table_sql)

        print("SQL table created successfully.")

        # ==================================
        # 6. PREPARE INSERT QUERY
        # ==================================

        sql_columns = ", ".join(
            f"[{column.replace(']', ']]')}]"
            for column in headers
        )

        placeholders = ", ".join(
            ["?"] * len(headers)
        )

        insert_sql = f"""
        INSERT INTO dbo.all_states_combined
        ({sql_columns})
        VALUES ({placeholders});
        """

        # ==================================
        # 7. IMPORT RECORDS IN BATCHES
        # ==================================

        batch = []
        total_records = 0

        print("\nStarting data import...\n")

        for row in reader:

            # Ignore completely empty CSV rows
            if not any(
                value not in (None, "")
                for value in row.values()
            ):
                continue

            # Preserve original text.
            # Convert empty CSV fields to SQL NULL.
            values = [
                None if row[column] == "" else row[column]
                for column in headers
            ]

            batch.append(values)

            if len(batch) >= BATCH_SIZE:

                cursor.executemany(
                    insert_sql,
                    batch
                )

                total_records += len(batch)

                print(
                    f"Imported: {total_records:,} records"
                )

                batch.clear()

        # Insert remaining records
        if batch:

            cursor.executemany(
                insert_sql,
                batch
            )

            total_records += len(batch)

        # ==================================
        # 8. COMMIT TRANSACTION
        # ==================================

        connection.commit()

        print("\n========== IMPORT COMPLETED ==========")

        print(
            "Total records imported:",
            f"{total_records:,}"
        )

        # ==================================
        # 9. VERIFY SQL ROW COUNT
        # ==================================

        sql_count = cursor.execute(
            """
            SELECT COUNT(*)
            FROM dbo.all_states_combined
            """
        ).fetchone()[0]

        print(
            "SQL Server record count:",
            f"{sql_count:,}"
        )

        if sql_count == total_records:
            print("\nSUCCESS: Record counts match!")

        else:
            print("\nWARNING: Record counts do not match.")

except Exception:

    connection.rollback()
    raise

finally:

    cursor.close()
    connection.close()

    print("\nSQL Server connection closed.")
