# Create VPC
resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block_vpc
  instance_tenancy = var.instance_tenancy

  tags = {
    Name = var.Name_vpc
  }
}

# Create Public Subnet
resource "aws_subnet" "public" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.cidr_block_pub_subnet
  availability_zone = var.availability_zone_pub_subnet

  tags = {
    Name = var.Name_pub_subnet
  }
}

# Create Private Subnet
resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.cidr_block_pvt_subnet
  availability_zone = var.availability_zone_pvt_subnet

  tags = {
    Name = var.Name_pvt_subnet
  }
}

# Create Internet Gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = var.Name_igw
  }
}

# Create Public Route Table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.route_cidr_block
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = var.Name_pub_rt
  }
}

# Associate Public Subnet with Public Route Table
resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# Create Elastic IP (for NAT Gateway)
resource "aws_eip" "lb" {
  domain = var.eip_domain

  tags = {
    Name = var.Name_eip
  }
}

# Create NAT Gateway (inside Public Subnet)
resource "aws_nat_gateway" "example" {
  subnet_id     = aws_subnet.public.id
  allocation_id = aws_eip.lb.id

  tags = {
    Name = var.Name_nat_gw
  }
}

# Create Private Route Table
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = var.route_cidr_block
    nat_gateway_id = aws_nat_gateway.example.id
  }

  tags = {
    Name = var.Name_pvt_rt
  }
}

# Associate Private Subnet with Private Route Table
resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}
