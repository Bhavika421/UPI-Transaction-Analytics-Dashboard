import pandas as pd
import glob
import os

folder = r"D:\analytics project\dataset\daily statistics"

files = glob.glob(os.path.join(folder, "*.xlsx"))

dataframes = []

for file in files:
    df = pd.read_excel(file)
    df["Source_File"] = os.path.basename(file)
    dataframes.append(df)

daily_master = pd.concat(dataframes, ignore_index=True)

output_folder = r"D:\analytics project\dataset\processed"
os.makedirs(output_folder, exist_ok=True)

output_file = os.path.join(output_folder, "daily_master.csv")

daily_master.to_csv(output_file, index=False)

print(f" Merged {len(files)} files")
print(f"Saved to: {output_file}")
print(daily_master.head())