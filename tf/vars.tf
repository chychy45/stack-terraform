variable "AWS_REGION" {
  description = "AWS default region."
  default     = "us-east-1"
}

variable "AWS_RUNNER" {
  description = "The runner of the terraform script."
  default     = "chichi"
}

variable "AWS_ENVIRONMENT" {
  description = "AWS dev environment"
  default     = "development"
}

variable "bucket_name" {
  type = string
}

variable "environment_tag" {
  default = "Dev"
}

variable "user_account_id" {
  description = "AWS Account ID where the user exists"
  type        = string
}

variable "AWS_ACCOUNT_ID" {
  description = "AWS Account ID for the role"
  type        = string
  default     = "401576130385"
}

variable "ROLE_ACCOUNT_ID" {
  description = "AWS account ID to assume the role in"
  type        = string
  default     = "417441725880"
}

variable "AWS_ROLE_NAME" {
  description = "IAM role name to assume"
  type        = string
  default     = "Engineer"
}