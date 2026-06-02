output "public_ip_ec2" {
  value = aws_instance.public_instance.public_ip
}