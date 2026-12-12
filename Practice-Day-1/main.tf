
## VPC ##
resource "aws_vpc" "dev" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }
}

## Subnet ##
resource "aws_subnet" "dev-1" {
  cidr_block        = var.public_subnet_cidr
  vpc_id            = aws_vpc.dev.id
  availability_zone = var.az_1

  tags = {
    Name = var.public_subnet_name
  }
}

resource "aws_subnet" "dev-2" {
  cidr_block        = var.private_subnet_cidr
  vpc_id            = aws_vpc.dev.id
  availability_zone = var.az_2

  tags = {
    Name = var.private_subnet_name
  }
}

## IGW ##
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id
}

## Public Route Table ##
resource "aws_route_table" "dev" {
  vpc_id = aws_vpc.dev.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev.id
  }
}

## Public Subnet Association ##
resource "aws_route_table_association" "dev" {
  route_table_id = aws_route_table.dev.id
  subnet_id      = aws_subnet.dev-1.id
}

## Elastic IP ##
resource "aws_eip" "dev" {
  domain = "vpc"
}

## NAT Gateway ##
resource "aws_nat_gateway" "pvt_network" {
  allocation_id = aws_eip.dev.id
  subnet_id     = aws_subnet.dev-1.id

  tags = {
    Name = var.nat_gateway_name
  }

  depends_on = [aws_internet_gateway.dev]
}

## Private Route Table ##
resource "aws_route_table" "pvt-rt" {
  vpc_id = aws_vpc.dev.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.pvt_network.id
  }
}

## Private Subnet Association ##
resource "aws_route_table_association" "pvt-association" {
  route_table_id = aws_route_table.pvt-rt.id
  subnet_id      = aws_subnet.dev-2.id
}

## Security Group ##
resource "aws_security_group" "sg" {
  name        = var.sg_name
  description = var.sg_description
  vpc_id      = aws_vpc.dev.id

  ingress {
    from_port   = var.ssh_port
    to_port     = var.ssh_port
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr
  }

  ingress {
    from_port   = var.http_port
    to_port     = var.http_port
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.allowed_cidr
  }
}

## Bastion Server ##
resource "aws_instance" "Bastion" {
  ami                    = var.instance_ami
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.dev-1.id
  vpc_security_group_ids = [aws_security_group.sg.id]

  tags = {
    Name = "Bastion-Server"
  }
}

## Private Server ##
resource "aws_instance" "Server" {
  ami                    = var.instance_ami
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.dev-2.id
  vpc_security_group_ids = [aws_security_group.sg.id]

  tags = {
    Name = "Private-Server"
  }
}
