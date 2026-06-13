# def cooperative_adjustment(vehicle1, vehicle2):
#     """
#     Simple cooperative safety logic.
#     """
#     if vehicle1["speed"] > vehicle2["speed"]:
#         vehicle1["speed"] *= 0.9
#     else:
#         vehicle2["speed"] *= 0.9

#     return vehicle1, vehicle2

def cooperative_adjustment(vehicle1, vehicle2, safe_distance=15):
    """
    Cooperative driving logic between two vehicles.
    """

    distance = vehicle1.get("distance_to_other", None)

    if distance is None:
        return vehicle1, vehicle2

    if distance < safe_distance:
        if vehicle1["speed"] > vehicle2["speed"]:
            vehicle1["speed"] *= 0.85
        else:
            vehicle2["speed"] *= 0.85

    return vehicle1, vehicle2