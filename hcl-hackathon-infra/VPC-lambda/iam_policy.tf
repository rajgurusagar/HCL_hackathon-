
resource "aws_iam_policy" "apigw_lambda_invoke_policy" {
  depends_on = [aws_iam_role.apigw_lambda_assume_role]
  name       = var.apigw_lambda_invoke_policy

  policy = jsonencode(
    {
      Version = "2012-10-17",
      Statement = [
        {
          Effect   = "Allow",
          Action   = "lambda:InvokeFunction",
          Resource = "*"
        }
      ]
    }
  )

}

