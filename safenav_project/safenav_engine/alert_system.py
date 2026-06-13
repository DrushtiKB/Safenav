def generate_alert(result):
    if result["collision"]:
        return f"⚠ COLLISION WARNING — distance {result['distance']:.2f} m. Reduce speed!"
    elif result["distance"] < 20:
        return f"⚠ CAUTION — vehicle nearby ({result['distance']:.2f} m)"
    else:
        return "SAFE"