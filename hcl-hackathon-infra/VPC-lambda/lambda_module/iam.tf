resource "aws_iam_role" "lambda_role" {
  name = var.hcl-lambda-role
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    name = var.hcl-lambda-role
  }
}

resource "aws_iam_role_policy_attachment" "terraform_lambda_policy" {
  depends_on = [aws_iam_policy.lamba_policy, aws_iam_role.lambda_role]
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_iam_role_policy_attachment" "terraform_lambda_policy_resources" {
  depends_on = [aws_iam_policy.lamba_policy, aws_iam_role.lambda_role]
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.lamba_policy.arn
}



# API GW role 

