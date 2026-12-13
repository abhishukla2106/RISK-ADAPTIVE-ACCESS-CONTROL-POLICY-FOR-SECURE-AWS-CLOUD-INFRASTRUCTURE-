
import json
import os
import boto3

from risk_engine import calculate_risk
from access_policy import access_decision

dynamodb = boto3.resource("dynamodb")

table = dynamodb.Table(
    os.environ["RISK_TABLE"]
)

def lambda_handler(event, context):

    # Evaluate access request
    risk = calculate_risk(event)

    # Make access decision
    decision = access_decision(
        risk["risk_level"]
    )

    # Store the decision
    table.put_item(
        Item={
            "request_id": str(context.aws_request_id),
            "risk_score": risk["risk_score"],
            "risk_level": risk["risk_level"],
            "decision": decision
        }
    )

    return {
        "statusCode": 200 if decision == "ALLOW" else 403,
        "body": json.dumps({
            "risk_score": risk["risk_score"],
            "risk_level": risk["risk_level"],
            "access_decision": decision
        })
    }
