
# Lambda execution role
resource "aws_iam_role" "risk_lambda_role" {
  name = "risk-adaptive-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# CloudWatch logging permission
resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role = aws_iam_role.risk_lambda_role.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Least privilege policy for DynamoDB
resource "aws_iam_role_policy" "risk_dynamodb_policy" {
  name = "risk-dynamodb-access"
  role = aws_iam_role.risk_lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "dynamodb:PutItem"
      ]
      Resource = aws_dynamodb_table.risk_logs.arn
    }]
  })
}
