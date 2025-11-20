resource "aws_lambda_function" "example" {
  depends_on    = [aws_cloudwatch_log_group.example, aws_iam_role.lambda_role]
  function_name = var.lambda_function_name
  role          = aws_iam_role.lambda_role.arn
  package_type  = "Image"
  image_uri     = var.imageid

  # need to check at the end
  #   image_config {
  #     entry_point = ["/lambda-entrypoint.sh"]
  #     command     = ["app.handler"]
  #   }

  vpc_config {
    subnet_ids                  = var.subnet_ids
    security_group_ids          = var.sg_id
    ipv6_allowed_for_dual_stack = true # Enable IPv6 support
  }

  logging_config {
    log_format            = "JSON"
    application_log_level = var.application_log_level
    system_log_level      = var.system_log_level
  }

  memory_size = 512
  timeout     = 30

  architectures = ["arm64"] # Graviton support for better price/performance
}

