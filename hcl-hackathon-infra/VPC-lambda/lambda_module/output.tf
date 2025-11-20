output "lambdafunction_invoke_url" {
  value = aws_lambda_function.example.invoke_arn
}

output "lambdafunction_name" {
  value = aws_lambda_function.example.function_name
}