# from utils import haversine_distance
# from prediction import predict_position
from safenav_engine.utils import haversine_distance
from safenav_engine.prediction import predict_position


COLLISION_THRESHOLD = 30  # meters
PREDICTION_TIME = 5  # seconds


def detect_collision(vehicle1, vehicle2):
    """
    Detect collision risk between two vehicles.
    """

    lat1, lon1 = predict_position(
        vehicle1["latitude"],
        vehicle1["longitude"],
        vehicle1["speed"],
        vehicle1["heading"],
        PREDICTION_TIME,
    )

    lat2, lon2 = predict_position(
        vehicle2["latitude"],
        vehicle2["longitude"],
        vehicle2["speed"],
        vehicle2["heading"],
        PREDICTION_TIME,
    )
    
    # lat1, lon1 = vehicle1["latitude"], vehicle1["longitude"]
    # lat2, lon2 = vehicle2["latitude"], vehicle2["longitude"]


    distance = haversine_distance(lat1, lon1, lat2, lon2)

    return {
        "collision": distance < COLLISION_THRESHOLD,
        "distance": distance,
    }
