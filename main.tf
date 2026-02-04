module "vpc" {
  source = "./modules/vpc"
  vpc_cidr_block = var.vpc_cidr_block
  environment = var.environment
}

module "gateways" {
  source = "./modules/gateways"
  environment = var.environment
  vpc_id      = module.vpc.vpc_id # VPC ID to attach Internet Gateway and NAT Gateway
  public_subnet_ids = module.vpc.public_subnet_ids # List of public subnet IDs
}

module "route_tables" {
  source = "./modules/route_tables" 
  environment = var.environment
  vpc_id = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  private_subnet_ids =  module.vpc.private_subnet_ids
  internet_gateway_id = module.gateways.internet_gateway_id
  nat_gateway_id = module.gateways.nat_gateway_id
}

module "sg" {
  source = "./modules/sg"
  environment = var.environment
  vpc_id = module.vpc.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
  bastion_allowed_ports = var.bastion_allowed_ports
}

module "ec2" {
  source = "./modules/ec2"
  environment = var.environment
  vpc_id = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
  bastion_security_group_id = module.sg.bastion_security_group_id
  private_security_group_id = module.sg.private_security_group_id
  instance_type = var.instance_type
  bastion_public_keys = var.bastion_public_keys
  private_ec2_public_keys = var.private_ec2_public_keys
}

module "alb" {
  source = "./modules/alb"
  environment = var.environment
  vpc_id = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
  private_ec2_instances_list = module.ec2.private_ec2_instances_list
  bastion_security_group_id = module.sg.bastion_security_group_id
  private_security_group_id = module.sg.private_security_group_id
  alb_security_group_id = module.sg.alb_security_group_id
  acm_certificate_arn = var.acm_certificate_arn
  target_port = var.target_port
}