
import csv
from pathlib import Path

# ==========================================
# 1. PROJECT FOLDER PATHS
# ==========================================

BASE_FOLDER = Path(
    r"C:\Users\chara\Documents\AquaWatch"
)

RAW_FOLDER = BASE_FOLDER / "Data" / "Raw"

OUTPUT_FOLDER = BASE_FOLDER / "Data" / "Processed"

OUTPUT_FILE = OUTPUT_FOLDER / "all_states_combined.csv"


# ==========================================
# 2. CHECK RAW FOLDER
# ==========================================

print("\n========== AQUAWATCH DATA CONSOLIDATION ==========\n")

print("Raw folder:", RAW_FOLDER)

if not RAW_FOLDER.exists():
    raise FileNotFoundError(
        f"Raw folder does not exist: {RAW_FOLDER}"
    )

csv_files = sorted(RAW_FOLDER.glob("*.csv"))

if not csv_files:
    raise FileNotFoundError(
        "No CSV files found in Raw folder. "
        "Please check the folder location."
    )

print(f"\nCSV files found: {len(csv_files)}")


# ==========================================
# 3. CREATE OUTPUT FOLDER
# ==========================================

OUTPUT_FOLDER.mkdir(parents=True, exist_ok=True)


# ==========================================
# 4. COMBINE CSV FILES
# ==========================================

master_headers = None
total_records = 0
successful_files = 0

with open(
    OUTPUT_FILE,
    "w",
    newline="",
    encoding="utf-8-sig"
) as output_file:

    writer = None

    for file_path in csv_files:

        print(f"\nProcessing: {file_path.name}")

        try:
            with open(
                file_path,
                "r",
                newline="",
                encoding="utf-8-sig"
            ) as input_file:

                reader = csv.DictReader(input_file)

                if not reader.fieldnames:
                    raise ValueError("CSV has no header row.")

                headers = reader.fieldnames

                # Validate headers against the first file
                if master_headers is None:

                    master_headers = headers.copy()

                    output_headers = master_headers + ["SourceFile"]

                    writer = csv.DictWriter(
                        output_file,
                        fieldnames=output_headers
                    )

                    writer.writeheader()

                elif headers != master_headers:

                    raise ValueError(
                        "Column headers do not match "
                        "the first CSV file."
                    )

                file_records = 0

                for row in reader:

                    # Skip completely empty rows
                    if not any(
                        value and value.strip()
                        for value in row.values()
                        if value is not None
                    ):
                        continue

                    row["SourceFile"] = file_path.name

                    writer.writerow(row)

                    file_records += 1

                total_records += file_records
                successful_files += 1

                print(
                    f"Records added: {file_records:,}"
                )

        except Exception as error:

            raise RuntimeError(
                f"\nError processing {file_path.name}: {error}"
            ) from error


# ==========================================
# 5. FINAL REPORT
# ==========================================

print("\n==========================================")
print("           CONSOLIDATION COMPLETE")
print("==========================================")

print(f"Files discovered: {len(csv_files)}")
print(f"Files processed:  {successful_files}")
print(f"Total records:    {total_records:,}")

print("\nOutput file:")
print(OUTPUT_FILE)

print("\n==========================================")
