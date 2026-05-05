
resource "aws_lambda_function" "python_lambda" {
  function_name = local.python_lambda_function_name
  role          = aws_iam_role.lambda_execution_role.arn
  filename      = data.archive_file.python_lambda_zip.output_path
  runtime       = "python3.11"
  handler       = "lambda-python.lambda_handler" # filename.handler_function_name
  package_type  = "Zip"                          # defaults to zip
  # default memory size is 128MB

  depends_on = [aws_cloudwatch_log_group.python_lambda_logs] # this way we won't create the lambda before the log group bc that would allow aws to create the log group
}

resource "aws_lambda_function" "node_lambda" {
  function_name = local.node_lambda_function_name
  role          = aws_iam_role.lambda_execution_role.arn
  filename      = data.archive_file.node_lambda_zip.output_path
  runtime       = "nodejs24.x"
  handler       = "lambda-node.handler" # filename.handler_function_name
  package_type  = "Zip"                 # defaults to zip
  # default memory size is 128MB

  depends_on = [aws_cloudwatch_log_group.python_lambda_logs] # this way we won't create the lambda before the log group bc that would allow aws to create the log group
}

# lambda function
## use terraform to zip the file
data "archive_file" "python_lambda_zip" {
  type        = "zip"
  source_file = "./lambda-python.py" # ← was ../
  output_path = "${path.module}/python.zip"
}

data "archive_file" "node_lambda_zip" {
  type        = "zip"
  source_file = "./lambda-node.js" # ← was ../
  output_path = "${path.module}/node.zip"
}
