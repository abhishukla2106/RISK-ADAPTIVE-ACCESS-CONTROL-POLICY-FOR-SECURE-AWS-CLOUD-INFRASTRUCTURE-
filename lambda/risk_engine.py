
def calculate_risk(event):

    risk_score = 0

    # Unknown IP address
    if event.get("unknown_ip", False):
        risk_score += 30

    # Multiple failed login attempts
    if event.get("failed_attempts", 0) >= 5:
        risk_score += 25

    # Unusual login time
    if event.get("unusual_time", False):
        risk_score += 15

    # Unrecognized device
    if event.get("unknown_device", False):
        risk_score += 30

    # Determine risk level
    if risk_score <= 30:
        risk_level = "LOW"

    elif risk_score <= 70:
        risk_level = "MEDIUM"

    else:
        risk_level = "HIGH"

    return {
        "risk_score": risk_score,
        "risk_level": risk_level
    }
