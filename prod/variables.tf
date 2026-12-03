variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "autodeploy"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "prod"
}

variable "azs" {
  description = "Three Availability Zones in the selected region"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the three public subnets"
  type        = list(string)
  default     = ["10.0.0.0/24", "10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for the three private subnets"
  type        = list(string)
  default     = ["10.0.16.0/20", "10.0.32.0/20", "10.0.48.0/20"]
}

variable "max_image_count" {
  description = "Maximum number of recent images to retain in the ECR repository before expiring older ones."
  type        = number
  default     = 3
}

variable "force_delete" {
  description = "If true, allows deleting the ECR repository even if it still contains images."
  type        = bool
  default     = false
}

variable "image_tag_mutability" {
  description = "Tag mutability setting for the repository. Use IMMUTABLE to prevent overwriting existing image tags, or MUTABLE to allow it."
  type        = string
  default     = "IMMUTABLE"
}

variable "github_allowed_subs" {
  type = list(string)
  default = [
    "repo:7ussen2del/DevyOpsy-frontend:ref:refs/heads/main",
    "repo:7ussen2del/auth-service:ref:refs/heads/main",
    "repo:7ussen2del/application-service:ref:refs/heads/main",
    "repo:7ussen2del/build-service:ref:refs/heads/main",
    "repo:7ussen2del/deployment-service:ref:refs/heads/main"
  ]
}