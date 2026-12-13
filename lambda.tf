
# Package the Python Lambda code
data "archive_file" "risk_lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda"
  output_path = "${path.module}/risk_lambda.zip"
}

# Create Lambda function
resource "aws_lambda_function" "risk_engine" {
  function_name = "risk-adaptive-access-engine"

  filename = data.archive_file.risk_lambda_zip.output_path

  source_code_hash = data.archive_file.risk_lambda_zip.output_base64sha256

  role = aws_iam_role.risk_lambda_role.arn

  handler = "lambda_function.lambda_handler"

  runtime = "python3.12"

  timeout = 15

  environment {
    variables = {
      RISK_TABLE = aws_dynamodb_table.risk_logs.name
    }
  }
}
