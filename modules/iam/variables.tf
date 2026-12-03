
variable "iam_roles" {
  description = "IAM Roles and their trust relationships"

  type = map(object({
    name    = string
    actions = set(string)
    service = string
  }))
}

variable "role_attachments" {
  description = "Managed policies attached to IAM roles"

  type = map(object({
    role_key   = string
    policy_arn = string
  }))
}
