module "eks" {

  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name = "project-bedrock-cluster"

  kubernetes_version = "1.33"

  vpc_id = var.vpc_id

  subnet_ids = var.private_subnets

  endpoint_public_access = true

  enabled_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  eks_managed_node_groups = {

    default = {

      instance_types = ["t3.micro"]

      desired_size = 2

      min_size = 2

      max_size = 3
    }
  }

  tags = {
    Project = "karatu-2025-capstone"
  }
}
