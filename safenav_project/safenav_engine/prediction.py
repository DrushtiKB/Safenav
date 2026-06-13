import math
# from utils import EARTH_RADIUS
from safenav_engine.utils import EARTH_RADIUS


def predict_position(lat, lon, speed, heading, dt):
    """
    Predict future GPS position.
    speed: m/s
    heading: degrees
    dt: seconds
    """
    distance = speed * dt
    heading_rad = math.radians(heading)

    dlat = (distance * math.cos(heading_rad)) / EARTH_RADIUS
    dlon = (distance * math.sin(heading_rad)) / (
        EARTH_RADIUS * math.cos(math.radians(lat))
    )

    new_lat = lat + math.degrees(dlat)
    new_lon = lon + math.degrees(dlon)

    return new_lat, new_lon
