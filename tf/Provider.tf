# Use the AWS profile you configured
provider "aws" {
  region  = var.AWS_REGION
  profile = "stack_prog_chichi"
}
