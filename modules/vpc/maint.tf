resource "aws_vpc" "virginia_vpc" {
  cidr_block = var.virginia_vpc.cidr

  tags = {
    "Name" = "vpc_virginia"
  }
}


resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.virginia_vpc.id
  cidr_block              = var.subnets_virginia[0]
  map_public_ip_on_launch = true

  tags = {
    "Name" = "public_subnet"
  }
}


resource "aws_subnet" "private_subnet" {
  vpc_id     = aws_vpc.virginia_vpc.id
  cidr_block = var.subnets_virginia[1]

  tags = {
    "Name" = "private_subnet"
  }

  depends_on = [aws_subnet.public_subnet]

}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.virginia_vpc.id

  tags = {
    "Name" = "igw_vpv_virginia"
  }
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.virginia_vpc.id
  route {
    cidr_block = var.route_table_cidr
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "assocation_public_subnet" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_route_table.id
}
