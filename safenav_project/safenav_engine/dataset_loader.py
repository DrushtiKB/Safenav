# import pandas as pd
# from safenav_engine.utils import calculate_heading

# def load_vehicle_dataset(file_path):
#     df = pd.read_csv(file_path, sep="\t")

#     df = df[["time", "latitude", "longitude", "speed (km/h)"]]
#     df.columns = ["timestamp", "latitude", "longitude", "speed"]

#     df["speed"] = df["speed"] / 3.6  # km/h → m/s

#     headings = [0]
#     for i in range(1, len(df)):
#         headings.append(
#             calculate_heading(
#                 df.iloc[i-1]["latitude"],
#                 df.iloc[i-1]["longitude"],
#                 df.iloc[i]["latitude"],
#                 df.iloc[i]["longitude"],
#             )
#         )

#     df["heading"] = headings
#     return df




import pandas as pd
from safenav_engine.utils import calculate_heading


def load_multi_vehicle_dataset(file_path, time_step=1):

    df = pd.read_csv(file_path)

    # Simulate time if missing
    if "time" not in df.columns and "timestamp" not in df.columns:
        df["time"] = range(0, len(df) * time_step, time_step)

    if "time" in df.columns:
        df.rename(columns={"time": "timestamp"}, inplace=True)

    # Standardize speed
    if "speed (km/h)" in df.columns:
        df["speed"] = df["speed (km/h)"] / 3.6
    elif "speed" in df.columns:
        df["speed"] = df["speed"] / 3.6


    vehicles = {}

    # Group by vehicle
    for vid, group in df.groupby("vehicle_id"):

        group = group.sort_values("timestamp")

        headings = [0]

        for i in range(1, len(group)):
            headings.append(
                calculate_heading(
                    group.iloc[i-1]["latitude"],
                    group.iloc[i-1]["longitude"],
                    group.iloc[i]["latitude"],
                    group.iloc[i]["longitude"],
                )
            )

        group["heading"] = headings

        vehicles[vid] = group.reset_index(drop=True)

    return vehicles