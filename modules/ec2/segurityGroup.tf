resource "aws_security_group" "public_instance_sg" {
  name        = "Group_0001"
  description = "Allow SSH and one port to receive request"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.ingress_port_list
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = [var.sg_ingress_cdir[0]]
    }
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}
