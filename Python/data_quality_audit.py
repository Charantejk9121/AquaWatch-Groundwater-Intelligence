
import pandas as pd
from pathlib import Path

# Dataset location
FILE_PATH = Path(
    r"C:\Users\chara\Documents\AquaWatch\Data\Processed\all_states_combined.csv"
)

print("\n========== AQUAWATCH DATA QUALITY AUDIT ==========\n")

# Load dataset without low-memory type guessing
df = pd.read_csv(FILE_PATH, low_memory=False)

print("Total records:", f"{len(df):,}")
print("Total columns:", len(df.columns))
print("Total missing cells:", f"{df.isna().sum().sum():,}")

# -----------------------------------------
# 1. MISSING VALUE ANALYSIS
# -----------------------------------------

print("\n========== MISSING VALUE ANALYSIS ==========\n")

missing = pd.DataFrame({
    "Missing_Count": df.isna().sum(),
    "Missing_Percentage": (df.isna().mean() * 100).round(2)
})

missing = missing.sort_values(
    by="Missing_Percentage",
    ascending=False
)

print(missing.to_string())


# -----------------------------------------
# 2. MIXED DATA TYPE INVESTIGATION
# -----------------------------------------

columns_to_check = [
    "Potential of Hydrogen (pH)",
    "Total Alkalinity (mg/L as CaCO3)",
    "Iron(mg/L)"
]

print("\n========== MIXED TYPE INVESTIGATION ==========\n")

for col in columns_to_check:

    if col not in df.columns:
        print(f"\nColumn not found: {col}")
        continue

    original = df[col].astype("string").str.strip()

    # Ignore blank strings when identifying invalid values
    non_blank = original.notna() & original.ne("")

    numeric = pd.to_numeric(
        original,
        errors="coerce"
    )

    invalid = non_blank & numeric.isna()

    print(f"\nColumn: {col}")
    print("Non-empty values:", int(non_blank.sum()))
    print("Valid numeric values:", int(numeric.notna().sum()))
    print("Non-numeric values:", int(invalid.sum()))

    if invalid.any():
        print("Examples of non-numeric values:")
        print(
            original[invalid]
            .value_counts()
            .head(15)
            .to_string()
        )
    else:
        print("No non-numeric values found.")


# -----------------------------------------
# 3. DUPLICATE CHECK
# -----------------------------------------

print("\n========== DUPLICATE CHECK ==========\n")

print("Exact duplicate rows:", df.duplicated().sum())

# -----------------------------------------
# 4. COLUMN NAMES
# -----------------------------------------

print("\n========== ALL COLUMN NAMES ==========\n")

for number, column in enumerate(df.columns, start=1):
    print(f"{number}. {column}")

print("\n========== AUDIT COMPLETED ==========\n")
