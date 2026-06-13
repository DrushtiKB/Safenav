# class KalmanFilter:
#     def __init__(self, process_variance=1e-5, measurement_variance=1e-2):
#         self.process_variance = process_variance
#         self.measurement_variance = measurement_variance
#         self.estimate = None
#         self.error_estimate = 1

#     def update(self, measurement):
#         if self.estimate is None:
#             self.estimate = measurement
#             return measurement

#         kalman_gain = self.error_estimate / (
#             self.error_estimate + self.measurement_variance
#         )

#         self.estimate = self.estimate + kalman_gain * (measurement - self.estimate)
#         self.error_estimate = (1 - kalman_gain) * self.error_estimate + self.process_variance

#         return self.estimate
class Kalman1D:
    def __init__(self, process_var=1e-4, measurement_var=1e-2):
        self.process_var = process_var
        self.measurement_var = measurement_var
        self.estimate = None
        self.error_est = 1

    def update(self, measurement):
        if self.estimate is None:
            self.estimate = measurement
            return measurement

        gain = self.error_est / (self.error_est + self.measurement_var)
        self.estimate = self.estimate + gain * (measurement - self.estimate)
        self.error_est = (1 - gain) * self.error_est + self.process_var
        return self.estimate


class GPSKalmanFilter:
    def __init__(self):
        self.lat_filter = Kalman1D()
        self.lon_filter = Kalman1D()

    def update(self, lat, lon):
        return (
            self.lat_filter.update(lat),
            self.lon_filter.update(lon),
        )
