# lambda role
resource "aws_iam_role" "lambda_execution_role" {
  name               = "lambda_one_exec_role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_doc.json
}

# assume role policy for lambda role
# your execution role needs this to specify that the lambda service can assume it
data "aws_iam_policy_document" "assume_role_doc" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}


# lambda policies
# for now we only need the basic lambda policy
# if we wanted more permissions we would create an inline policy for the role or an aws_iam_role_poilcy_resource or an aws_iam_policy with an aws_iam_role_policy_attachment
resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}
