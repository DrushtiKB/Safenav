# from safenav_engine.collision_detection import detect_collision

# vehicle1 = {
#     "latitude": 18.52062,
#     "longitude": 73.85646,
#     "speed": 5,      # m/s
#     "heading": 90,
# }

# vehicle2 = {
#     "latitude": 18.52070,
#     "longitude": 73.85645,
#     "speed": 5,
#     "heading": 270,
# }

# result = detect_collision(vehicle1, vehicle2)
# print(result)
from safenav_engine.collision_detection import detect_collision
from safenav_engine.alert_system import generate_alert

vehicle1 = {
    "latitude": 18.520620,
    "longitude": 73.856460,
    "speed": 0,
    "heading": 90,
}

vehicle2 = {
    "latitude": 18.520780,
    "longitude": 73.856480,
    "speed": 0,
    "heading": 270,
}


result = detect_collision(vehicle1, vehicle2)

if result["collision"]:
    # print(result)
    print(generate_alert(result))