output "github_oidc_provider_arn" {
  value       = aws_iam_openid_connect_provider.github.arn
  description = "ARN of the GitHub Actions OIDC Provider"
}

output "github_actions_role_arn" {
  value       = aws_iam_role.github_actions.arn
  description = "ARN of the shared GitHub Actions IAM Role"
}

output "iam_role_arns" {
  value = {
    for key, role in aws_iam_role.roles :
    key => role.arn
  }
}

output "load_balancer_controller_role_arn" {
  value       = aws_iam_role.lb_controller.arn
  description = "ARN of the AWS Load Balancer Controller IAM Role"
}