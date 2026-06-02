output "vpc_arn" {
  value = module.vpc.arn_vpc
}

output "public_ip_ec2" {
  value = module.ec2.public_ip_ec2
}