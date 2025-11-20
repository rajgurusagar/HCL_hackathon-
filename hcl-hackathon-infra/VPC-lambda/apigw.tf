data "local_file" "json_file" {
  filename = "${path.module}/openapispec.json"
}

locals {
  json_data = jsondecode(data.local_file.json_file.content)
}

resource "aws_api_gateway_rest_api" "patientservice" {
  depends_on  = [module.patient_service]
  body        = data.local_file.json_file.content
  name        = var.apigw_name
  description = "This is my API for demonstration purposes"
  endpoint_configuration {
    types            = ["PRIVATE"]
    vpc_endpoint_ids = [aws_vpc_endpoint.example[0].id, aws_vpc_endpoint.example[1].id, aws_vpc_endpoint.example[2].id]
  }
}

resource "aws_api_gateway_resource" "testresource" {
  depends_on  = [module.patient_service]
  parent_id   = aws_api_gateway_rest_api.patientservice.root_resource_id
  path_part   = "patients"
  rest_api_id = aws_api_gateway_rest_api.patientservice.id
}

resource "aws_api_gateway_method" "testMethod" {
  depends_on    = [module.patient_service]
  rest_api_id   = aws_api_gateway_rest_api.patientservice.id
  resource_id   = aws_api_gateway_resource.testresource.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "MyDemoIntegration" {
  depends_on              = [module.patient_service]
  rest_api_id             = aws_api_gateway_rest_api.patientservice.id
  resource_id             = aws_api_gateway_resource.testresource.id
  http_method             = aws_api_gateway_method.testMethod.http_method
  integration_http_method = "GET"
  uri                     = module.patient_service.lambdafunction_invoke_url
  type                    = "AWS"
  passthrough_behavior    = "WHEN_NO_TEMPLATES"
}

resource "aws_api_gateway_deployment" "testdep" {
  depends_on  = [module.patient_service]
  rest_api_id = aws_api_gateway_rest_api.patientservice.id
  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.testresource.id,
      aws_api_gateway_method.testMethod.id,
      aws_api_gateway_integration.MyDemoIntegration.id,
    ]))
  }
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_lambda_permission" "api_gw" {
  depends_on    = [module.patient_service]
  statement_id  = "AllowExecutionFromAPIGateway"
  action        = "lambda:InvokeFunction"
  function_name = module.patient_service.lambdafunction_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.patientservice.execution_arn}/*/*"
}

output "api_invoke_url" {
  value = "${aws_api_gateway_stage.example.invoke_url}/${aws_api_gateway_resource.testresource.path_part}"
}


resource "aws_api_gateway_stage" "example" {
  depends_on    = [module.patient_service]
  deployment_id = aws_api_gateway_deployment.testdep.id
  rest_api_id   = aws_api_gateway_rest_api.patientservice.id
  stage_name    = "example"
}

