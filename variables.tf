# VPC CIDR block
variable "cidr_block_vpc" {
  description = "CIDR block for the VPC"
  type        = string
}

# VPC Tenancy
variable "instance_tenancy" {
  description = "Tenancy option for instances launched in the VPC"
  type        = string
}

# VPC Name
variable "Name_vpc" {
  description = "Name tag for the VPC"
  type        = string
}

# Public Subnet CIDR block
variable "cidr_block_pub_subnet" {
  description = "CIDR block for the public subnet"
  type        = string
}

# Public Subnet Availability Zone
variable "availability_zone_pub_subnet" {
  description = "Availability Zone for the public subnet"
  type        = string
}

# Public Subnet Name
variable "Name_pub_subnet" {
  description = "Name tag for the public subnet"
  type        = string
}

# Private Subnet CIDR block
variable "cidr_block_pvt_subnet" {
  description = "CIDR block for the private subnet"
  type        = string
}

# Private Subnet Availability Zone
variable "availability_zone_pvt_subnet" {
  description = "Availability Zone for the private subnet"
  type        = string
}

# Private Subnet Name
variable "Name_pvt_subnet" {
  description = "Name tag for the private subnet"
  type        = string
}

# Internet Gateway Name
variable "Name_igw" {
  description = "Name tag for the Internet Gateway"
  type        = string
}

# Public Route Table CIDR block
variable "route_cidr_block" {
  description = "CIDR block for the public route table route"
  type        = string
}

# Public Route Table Name
variable "Name_pub_rt" {
  description = "Name tag for the public route table"
  type        = string
}

# Elastic IP Domain
variable "eip_domain" {
  description = "Domain for the Elastic IP"
  type        = string
}

# Elastic IP Name
variable "Name_eip" {
  description = "Name tag for the Elastic IP"
  type        = string
}

# NAT Gateway Name
variable "Name_nat_gw" {
  description = "Name tag for the NAT Gateway"
  type        = string
}

# Private Route Table Name
variable "Name_pvt_rt" {
  description = "Name tag for the private route table"
  type        = string
}

