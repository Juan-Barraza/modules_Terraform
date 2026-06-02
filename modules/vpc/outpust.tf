output "arn_vpc" {
  value = aws_vpc.virginia_vpc.arn
}

output "subnet_public_id" {
  value = aws_subnet.public_subnet.id
}

output "vpc_id" {
  value = aws_vpc.virginia_vpc.id
}