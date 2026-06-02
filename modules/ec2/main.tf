
resource "aws_instance" "public_instance" {
  ami                    = var.ec2_spects.ami
  instance_type          = var.ec2_spects.instance_type
  subnet_id              = var.subnet_id
  key_name               = var.key_pairs
  vpc_security_group_ids = [aws_security_group.public_instance_sg.id]

  tags = {
    "Name" = "Instance dev"
  }
}
