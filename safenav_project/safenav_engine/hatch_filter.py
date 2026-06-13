# class HatchFilter:
#     def __init__(self):
#         self.prev = None

#     def smooth(self, value):
#         if self.prev is None:
#             self.prev = value
#             return value

#         smoothed = (self.prev + value) / 2
#         self.prev = smoothed
#         return smoothed
class HatchFilter:
    def __init__(self, window_size=5):
        self.window_size = window_size
        self.lat_history = []
        self.lon_history = []

    def smooth(self, lat, lon):
        self.lat_history.append(lat)
        self.lon_history.append(lon)

        if len(self.lat_history) > self.window_size:
            self.lat_history.pop(0)
            self.lon_history.pop(0)

        lat_avg = sum(self.lat_history) / len(self.lat_history)
        lon_avg = sum(self.lon_history) / len(self.lon_history)

        return lat_avg, lon_avg
