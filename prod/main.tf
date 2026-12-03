
module "vpc" {
  source = "../modules/vpc"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "iam" {
  source = "../modules/iam"

  iam_roles        = var.iam_roles
  role_attachments = var.role_attachments
}

module "eks" {
  source = "../modules/eks"

  cluster_name        = var.cluster_name
  cluster_version     = var.cluster_version
  authentication_mode = var.authentication_mode
  max_unavailable     = var.max_unavailable

  subnet_ids = module.vpc.private_subnet_ids
  role_arn   = module.iam.iam_role_arns


  node_groups = var.node_groups
  eks_addons = var.eks_addons
  
  depends_on = [
    module.iam
  ]
}
