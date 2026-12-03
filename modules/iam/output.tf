
output "iam_role_arns" {
  value = {
    for key, role in aws_iam_role.roles :
    key => role.arn
  }
}
