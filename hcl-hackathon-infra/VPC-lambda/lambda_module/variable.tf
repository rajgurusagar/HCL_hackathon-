variable "lambda_function_name" {
  default = "hcl-hackathon-lambda"
}

variable "hcl-lambda-role" {
  default = "hcl-lambda-role"
}

variable "iam_lambda_policy" {
  default = "hcl-iam_lambda_policy"
}

variable "imageid" {
  default = ""
}

variable "subnet_ids" {
  default = []
  type    = list(string)
}

variable "sg_id" {
  default = []
  type    = list(string)
}

variable "system_log_level" {
  default = "WARN"
}

variable "application_log_level" {
  default = "INFO"
}