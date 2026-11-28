
import pandas as pd
from pathlib import Path

BASE_FOLDER = Path(
    r"C:\Users\chara\Documents\AquaWatch"
)

INPUT_FILE = (
    BASE_FOLDER
    / "Data"
    / "Processed"
    / "all_states_combined.csv"
)

OUTPUT_FILE = (
    BASE_FOLDER
    / "Data"
    / "Processed"
    / "data_quality_exceptions.csv"
)

df = pd.read_csv(INPUT_FILE, low_memory=False)

# Chemical columns to validate
chemical_columns = [
    "Potential of Hydrogen (pH)",
    "Total Alkalinity (mg/L as CaCO3)",
    "Iron(mg/L)"
]

# Keep useful identification details
id_columns = [
    "Station",
    "State",
    "District",
    "Data Acquisition Time",
    "SourceFile"
]

exceptions = []

for column in chemical_columns:

    original = df[column].astype("string").str.strip()

    non_blank = original.notna() & original.ne("")

    numeric = pd.to_numeric(
        original,
        errors="coerce"
    )

    invalid_mask = non_blank & numeric.isna()

    bad_rows = df.loc[invalid_mask, id_columns].copy()

    bad_rows["Parameter"] = column
    bad_rows["OriginalValue"] = original[invalid_mask].values
    bad_rows["Issue"] = "Non-numeric value"

    exceptions.append(bad_rows)

# Combine all exceptions
if exceptions:
    result = pd.concat(
        exceptions,
        ignore_index=True
    )
else:
    result = pd.DataFrame()

# Export without modifying original dataset
result.to_csv(
    OUTPUT_FILE,
    index=False,
    encoding="utf-8-sig"
)

print("\n========== AQUAWATCH EXCEPTION REPORT ==========\n")

print("Exceptions identified:", len(result))

if not result.empty:
    print("\nExceptions by parameter:")
    print(result["Parameter"].value_counts().to_string())

    print("\nException details:")
    print(result.to_string(index=False))

print("\nSaved to:")
print(OUTPUT_FILE)

print("\nOriginal dataset remains unchanged.")
