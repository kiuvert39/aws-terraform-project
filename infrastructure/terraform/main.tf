data "aws_availability_zones" "available" {
  state = "available"
}

module "networking" {
  source             = "./modules/networking"
  vpc_cidr           = var.vpc_cidr
  project_name       = var.project_name
  environment        = var.environment
  availability_zones = slice(data.aws_availability_zones.available.names, 0, 2)
}


module "security_groups" {
  source = "./modules/security-groups"

  vpc_id       = module.networking.vpc_id
  project_name = var.project_name
  environment  = var.environment
}