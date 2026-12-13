
resource "aws_dynamodb_table" "risk_logs" {

  name         = "risk-adaptive-access-logs"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "request_id"

  attribute {
    name = "request_id"
    type = "S"
  }

  tags = {
    Project = "Risk-Adaptive-Access-Control"
  }
}
