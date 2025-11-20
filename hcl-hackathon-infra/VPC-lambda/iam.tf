# API GW role 

resource "aws_iam_role" "apigw_lambda_assume_role" {
  name = var.apigw_lambda_assume_role

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "apigateway.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    name = var.apigw_lambda_assume_role
  }
}

resource "aws_iam_role_policy_attachment" "terraform_lambda_policy_resources" {
  depends_on = [aws_iam_policy.apigw_lambda_invoke_policy, aws_iam_role.apigw_lambda_assume_role]
  role       = aws_iam_role.apigw_lambda_assume_role.name
  policy_arn = aws_iam_policy.apigw_lambda_invoke_policy.arn
}