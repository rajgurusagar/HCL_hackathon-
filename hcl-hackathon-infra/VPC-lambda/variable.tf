# VPC variables
variable "vpc_cidr" {
  default = "20.0.0.0/16"
}

variable "vpc_name" {
  default = "hcl-hackathon-vpc"
}

variable "subnet_public_cidr" {
  default = "20.0.0.0/24"
}

variable "subnet_private_cidr" {
  default = "20.0.1.0/24"
}

#PROVIDER variables
variable "region" {
  default = "ap-south-1"
}

variable "access_key" {
  default   = ""
  sensitive = true
}

variable "secret_key" {
  default   = ""
  sensitive = true
}




variable "apigw_lambda_assume_role" {
  default = "apigw_lambda_assume_role"
}

variable "apigw_lambda_invoke_policy" {
  default = "apigw_lambda_invoke_policy"
}

variable "apigw_name" {
  default = "hcl-hackathon-patient-service"
}

variable "hcl-hackthon-lambda-sg" {
  default = "hcl-hackthon-lambda-sg"
}

variable "system_log_level_appointment_service" {
  default = "WARN"
}

variable "application_log_level_appointment_service" {
  default = "INFO"
}

variable "env" {
  default = "DEV"
}

variable "registry-url" {
  default = ""
}

variable "dockerusername" {
  default = ""
}