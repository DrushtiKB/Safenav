# from safenav_engine.dataset_loader import load_vehicle_dataset
# from safenav_engine.collision_detection import detect_collision
# from safenav_engine.alert_system import generate_alert

# # v1 = load_vehicle_dataset("vehicle1datafile.txt")
# # v2 = load_vehicle_dataset("vehicle2data.txt")
# v1 = load_vehicle_dataset("dataset/vehicle1datafile.txt")
# v2 = load_vehicle_dataset("dataset/vehicle2data.txt")


# steps = min(len(v1), len(v2))

# for i in range(steps):
#     vehicle1 = v1.iloc[i].to_dict()
#     vehicle2 = v2.iloc[i].to_dict()

#     result = detect_collision(vehicle1, vehicle2)
#     alert = generate_alert(result)

#     print(f"Step {i}: {alert}")

from safenav_engine.collision_detection import detect_collision
from safenav_engine.alert_system import generate_alert
from safenav_engine.dataset_loader import load_vehicle_dataset

# vehicles = [
#     {"latitude": 18.5200, "longitude": 73.8560, "speed": 8, "heading": 90},
#     {"latitude": 18.5200, "longitude": 73.8563, "speed": 8, "heading": 270},
#     {"latitude": 18.5202, "longitude": 73.8561, "speed": 6, "heading": 180},
#     {"latitude": 18.5198, "longitude": 73.8562, "speed": 5, "heading": 0},
# ]


vehicle1_data = load_vehicle_dataset(
    "\safenav_project_implementation\safenav_project\safenav_engine\classified_with_gyro_speed (1).csv"
)

vehicle2_data = load_vehicle_dataset(
    "\safenav_project_implementation\safenav_project\safenav_engine\classified_with_potholes (1).csv"
)

steps = min(len(vehicle1_data), len(vehicle2_data))


for i in range(steps):
   vehicle1 = vehicle1_data.iloc[i].to_dict()
   vehicle2 = vehicle2_data.iloc[i].to_dict()
   
   result = detect_collision(vehicle1,vehicle2)
   
   if result["collision"]:
       print(f"Step {i}: {generate_alert(result)}") 

# for i in range(len(vehicles)):
#     for j in range(i + 1, len(vehicles)):
#         result = detect_collision(vehicles[i], vehicles[j])

#         if result["collision"] or result["distance"] < 20:
#             print(f"Vehicle {i} & {j}: {generate_alert(result)}")
