output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}


output "repository_urls" {
  value = { for k, v in module.ecr_repository : k => v.repository_url }
}

output "repository_arns" {
  value = { for k, v in module.ecr_repository : k => v.repository_arn }
}