module "vpc" {
  source = "./modules/vpc"
  virginia_vpc = var.virginia_vpc
  subnets_virginia = var.subnets_virginia
  route_table_cidr =  var.route_table_cidr
}

module "ec2" {
  source = "./modules/ec2"
  ec2_spects = var.ec2_spects
  ingress_port_list = var.ingress_port_list
  sg_ingress_cdir = var.sg_ingress_cdir
  subnet_id = module.vpc.subnet_public_id
  vpc_id = module.vpc.vpc_id
  key_pairs = data.aws_key_pair.name.key_name
}