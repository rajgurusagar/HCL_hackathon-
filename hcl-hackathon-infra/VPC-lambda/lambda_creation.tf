module "appointment_service" {
  source = "./lambda_module"

  lambda_function_name  = "hcl-hackathon-lambda-${local.appointment_service_name}"
  hcl-lambda-role       = "hcl-lambda-role-${local.appointment_service_name}"
  iam_lambda_policy     = "hcl-iam_lambda_policy-${local.appointment_service_name}"
  imageid               = "${local.registry_url}/AWS/patient-service:latest"
  subnet_ids            = [aws_subnet.private_subnet.id, aws_subnet.public_subnet.id]
  sg_id                 = [aws_security_group.allow_tls.id]
  system_log_level      = var.system_log_level_appointment_service
  application_log_level = var.application_log_level_appointment_service
}


module "patient_service" {
  source                = "./lambda_module"
  lambda_function_name  = "hcl-hackathon-lambda-${local.patient_service_name}"
  hcl-lambda-role       = "hcl-lambda-role-${local.patient_service_name}"
  iam_lambda_policy     = "hcl-iam_lambda_policy-${local.patient_service_name}"
  imageid               = "${local.registry_url}/AWS/patient-service:latest"
  subnet_ids            = [aws_subnet.private_subnet.id, aws_subnet.public_subnet.id]
  sg_id                 = [aws_security_group.allow_tls.id]
  system_log_level      = var.system_log_level_appointment_service
  application_log_level = var.application_log_level_appointment_service
}

locals {
  appointment_service_name = "appointment_service_${var.env}"
  patient_service_name     = "patient_service_${var.env}"
  #imageid = "patient-service:latest"
  registry_url = data.terraform_remote_state.common.outputs.ecr_registry_url
  #dockerusername = "AWS"
}


data "terraform_remote_state" "common" {
  backend = "s3"
  config = {
    bucket = "hcl-hackathon-tfstate-bucket"
    key    = "statefile"
    region = "ap-south-1"
  }
}

