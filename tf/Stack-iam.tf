# Data source to get current AWS account info
data "aws_caller_identity" "current" {}

# 1. Create IAM policy for the user to assume the role
resource "aws_iam_policy" "assume_engineer_role_policy" {
  name        = "AssumeEngineerRolePolicy-${var.AWS_RUNNER}"
  description = "Policy to allow ${var.AWS_RUNNER} to assume the Engineer role"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "sts:AssumeRole"
        Resource = "arn:aws:iam::${var.ROLE_ACCOUNT_ID}:role/${var.AWS_ROLE_NAME}"
      }
    ]
  })

  tags = {
    Environment = var.environment_tag
    Runner      = var.AWS_RUNNER
  }
}

# 2. Attach the policy to the user
resource "aws_iam_user_policy_attachment" "stack_prog_chichi_assume_role" {
  user       = "stack_prog_${var.AWS_RUNNER}"
  policy_arn = aws_iam_policy.assume_engineer_role_policy.arn
}

# Outputs
output "assume_role_policy_arn" {
  description = "ARN of the policy that allows assuming the Engineer role"
  value       = aws_iam_policy.assume_engineer_role_policy.arn
}

output "target_role_arn" {
  description = "Target role ARN to assume"
  value       = "arn:aws:iam::${var.ROLE_ACCOUNT_ID}:role/${var.AWS_ROLE_NAME}"
}

output "current_account_id" {
  description = "Current AWS Account ID"
  value       = data.aws_caller_identity.current.account_id
}

output "user_name" {
  description = "User name that can assume the role"
  value       = "stack_prog_${var.AWS_RUNNER}"
}