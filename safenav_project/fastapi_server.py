from fastapi import FastAPI, Body
from pydantic import BaseModel
import time
import uvicorn

# IMPORT YOUR EXISTING ENGINE MODULES
from safenav_engine.collision_detection import detect_collision
from safenav_engine.smartcoop import cooperative_adjustment
#from safenav_engine.kalman_filter import KalmanFilter # If you have this ready
from safenav_engine.kalman_filter import GPSKalmanFilter
from safenav_engine.prediction import predict_position

app = FastAPI()

# In-memory store for multi-device support
# Format: { "device_id": { data } }
active_vehicles = {}

class VehicleData(BaseModel):
    id: str
    latitude: float
    longitude: float
    speed: float
    heading: float

@app.get("/")
async def root():
    return {"status": "SafeNav Engine Online", "active_devices": list(active_vehicles.keys())}

@app.post("/ping")
async def process_vehicle_update(data: VehicleData):
    current_time = time.time()
    
    # 1. Store/Update this vehicle's live state
    active_vehicles[data.id] = {
        "id": data.id,
        "latitude": data.latitude,
        "longitude": data.longitude,
        "speed": data.speed,
        "heading": data.heading,
        "last_seen": current_time
    }

    # 2. Cleanup: Remove stale devices (off for more than 10 seconds)
    inactive = [uid for uid, v in active_vehicles.items() if current_time - v["last_seen"] > 10]
    for uid in inactive:
        del active_vehicles[uid]

    # 3. Multi-Device Collision Check
    alerts = []
    recommendation = "Maintain Course"
    
    this_v = active_vehicles[data.id]
    
    for other_id, other_v in active_vehicles.items():
        if other_id == data.id:
            continue
 
        # Run YOUR Collision Detection Logic
        # (This uses your PREDICTION_TIME internally)
        result = detect_collision(this_v, other_v)

        if result["collision"]:
            # Inject distance for SmartCoop logic
            this_v["distance_to_other"] = result["distance"]
            
            # Run YOUR SMARTCOOP Coordination
            v1_new, v2_new = cooperative_adjustment(this_v, other_v)
            
            alerts.append(f"COLLISION RISK: {other_id} ({round(result['distance'], 1)}m)")
            recommendation = f"SMARTCOOP: Slow to {round(v1_new['speed'], 1)} m/s"

    return {
        "alerts": alerts,
        "recommendation": recommendation,
        "server_time": current_time
    }

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)


# from fastapi import FastAPI
# from pydantic import BaseModel
# import time
# import uvicorn

# # IMPORT YOUR ENGINE MODULES
# from safenav_engine.collision_detection import detect_collision
# from safenav_engine.smartcoop import cooperative_adjustment
# from safenav_engine.prediction import predict_position

# app = FastAPI()

# # Store all active devices
# active_vehicles = {}

# # Request model
# class VehicleData(BaseModel):
#     id: str
#     latitude: float
#     longitude: float
#     speed: float
#     heading: float

# # Root check
# @app.get("/")
# async def root():
#     return {
#         "status": "SafeNav Engine Online",
#         "active_devices": list(active_vehicles.keys())
#     }

# # Main API
# @app.post("/ping")
# async def process_vehicle_update(data: VehicleData):
#     current_time = time.time()

#     # ✅ 1. Update vehicle data
#     active_vehicles[data.id] = {
#         "id": data.id,
#         "latitude": data.latitude,
#         "longitude": data.longitude,
#         "speed": data.speed,
#         "heading": data.heading,
#         "last_seen": current_time
#     }

#     # ✅ 2. Remove inactive devices
#     inactive = [
#         uid for uid, v in active_vehicles.items()
#         if current_time - v["last_seen"] > 10
#     ]
#     for uid in inactive:
#         del active_vehicles[uid]

#     alerts = []
#     recommendation = "Maintain Course"

#     this_v = active_vehicles[data.id]

#     # ✅ 3. Multi-device loop
#     for other_id, other_v in active_vehicles.items():
#         if other_id == data.id:
#             continue

#         # 🔥 STEP 1: Predict future positions
#         pred_v1 = predict_position(this_v)
#         pred_v2 = predict_position(other_v)

#         # 🔥 STEP 2: Collision check on predicted data
#         result = detect_collision(pred_v1, pred_v2)

#         if result["collision"]:
#             # Inject predicted distance
#             this_v["distance_to_other"] = result["distance"]

#             # 🔥 STEP 3: SmartCoop adjustment
#             v1_new, v2_new = cooperative_adjustment(this_v, other_v)

#             alerts.append(
#                 f"COLLISION RISK with {other_id} ({round(result['distance'], 1)}m)"
#             )

#             recommendation = f"SMARTCOOP: Reduce speed to {round(v1_new['speed'], 1)} m/s"

#     return {
#         "alerts": alerts,
#         "recommendation": recommendation,
#         "server_time": current_time
#     }

# # Run server
# if __name__ == "__main__":
#     uvicorn.run(app, host="0.0.0.0", port=8000)