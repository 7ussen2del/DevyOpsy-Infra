variable "environment" {
  type        = string
  default     = "prod"
  description = "Deployment environment name"
}

variable "github_allowed_subs" {
  type        = list(string)
  description = "List of allowed GitHub OIDC subject (sub) claims for the platform repositories"
}

variable "ecr_repo_arns" {
  type        = list(string)
  description = "List of ECR repository ARNs that GitHub Actions is allowed to push/pull images to"
}