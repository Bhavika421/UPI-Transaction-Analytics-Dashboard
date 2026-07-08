import pandas as pd
import glob
import os

folder = r"D:\analytics project\dataset\downtime"

files = glob.glob(os.path.join(folder, "*.xlsx"))

dfs = []

for file in files:
    df = pd.read_excel(file)

    df["Source_File"] = os.path.basename(file)

    dfs.append(df)

downtime_master = pd.concat(dfs, ignore_index=True)
output_folder = r"D:\analytics project\dataset\processed"
os.makedirs(output_folder, exist_ok=True)

output_file = os.path.join(output_folder, "downtime_master.csv")
downtime_master.to_csv(output_file, index=False)

print("Done!")
print(downtime_master.head())