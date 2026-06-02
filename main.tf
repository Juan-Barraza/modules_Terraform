module "vpc" {
  source = "./modules/vpc"
  virginia_vpc = var.virginia_vpc
  subnets_virginia = var.subnets_virginia
  route_table_cidr =  var.route_table_cidr
}