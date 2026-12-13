
def access_decision(risk_level):

    if risk_level == "LOW":
        return "ALLOW"

    elif risk_level == "MEDIUM":
        return "RESTRICT"

    else:
        return "DENY"
