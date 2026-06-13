from safenav_engine.dataset_loader import load_multi_vehicle_dataset
from safenav_engine.collision_detection import detect_collision
from safenav_engine.alert_system import generate_alert


DATA_FILE = r"safenav_engine\classified_with_potholes (1).csv"


def run_simulation():

    vehicles = load_multi_vehicle_dataset(DATA_FILE)

    print(f"Loaded {len(vehicles)} vehicles")


    # Find common time length
    steps = min(len(v) for v in vehicles.values())


    for t in range(steps):

        states = []

        for vid, df in vehicles.items():

            state = df.iloc[t].to_dict()
            state["id"] = vid

            states.append(state)


        # Compare all pairs
        for i in range(len(states)):
            for j in range(i + 1, len(states)):

                v1 = states[i]
                v2 = states[j]

                result = detect_collision(v1, v2)

                if result["collision"]:
                    print(f"🚨 [Time {t}s] Vehicle {v1['id']} ↔ {v2['id']} → {generate_alert(result)}")


if __name__ == "__main__":
    run_simulation()