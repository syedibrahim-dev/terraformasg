module "vpc" {
  source = "./modules/vpc"

  vpc_cidr           = var.networking_config.vpc_cidr
  public_subnets     = var.networking_config.public_subnets
  private_subnets    = var.networking_config.private_subnets
  availability_zones = var.networking_config.availability_zones

  enable_dns_support   = var.networking_config.enable_dns_support
  enable_dns_hostnames = var.networking_config.enable_dns_hostnames

  vpc_tags            = var.networking_config.vpc_tags
  igw_tags            = var.networking_config.igw_tags
  public_subnet_tags  = var.networking_config.public_subnet_tags
  private_subnet_tags = var.networking_config.private_subnet_tags
}
module "web_instance_sg" {
  source = "./modules/security_groups"

  name          = var.web_config.web_sg_name
  vpc_id        = module.vpc.vpc_id
  ingress_rules = var.web_config.web_instance_ingress_rules
  egress_rules  = var.web_config.web_instance_egress_rules
  tags          = var.web_config.web_sg_tags

  allowed_sg_ids = [module.alb_sg.security_group_id]
}

module "alb_sg" {
  source = "./modules/security_groups"

  name           = var.web_config.alb_sg_name
  vpc_id         = module.vpc.vpc_id
  ingress_rules  = var.web_config.alb_ingress_rules
  egress_rules   = var.web_config.alb_egress_rules
  tags           = var.web_config.alb_sg_tags
  allowed_sg_ids = []
}

module "wordpress" {
  source = "./modules/ec2_wordpress"

  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  ami_id            = var.web_config.ami_id
  instance_type     = var.web_config.instance_type
  key_name          = var.web_config.key_name

  min_size         = var.asg_min_size
  max_size         = var.asg_max_size
  desired_capacity = var.asg_desired_capacity

  web_sg_name                 = var.web_config.web_sg_name
  alb_sg_name                 = var.web_config.alb_sg_name
  alb_name                    = var.web_config.alb_name
  tg_name                     = var.web_config.tg_name
  launch_template_name_prefix = var.web_config.launch_template_name_prefix
  asg_name                    = var.web_config.asg_name
  asg_instance_name           = var.web_config.asg_instance_name

  web_sg_tags = var.web_config.web_sg_tags
  alb_sg_tags = var.web_config.alb_sg_tags
  alb_tags    = var.web_config.alb_tags
  tg_tags     = var.web_config.tg_tags

  web_instance_egress_rules = var.web_config.web_instance_egress_rules
  alb_ingress_rules         = var.web_config.alb_ingress_rules
  alb_egress_rules          = var.web_config.alb_egress_rules
  web_instance_sg_id        = module.web_instance_sg.security_group_id
  alb_sg_id                 = module.alb_sg.security_group_id
}







