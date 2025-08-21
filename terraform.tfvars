cidr_block_vpc     = "10.0.0.0/16"
instance_tenancy   = "default"
Name_vpc           = "somyadeep-vpc"

cidr_block_pub_subnet        = "10.0.1.0/24"
availability_zone_pub_subnet = "us-west-1b"
Name_pub_subnet              = "somyadeep-public-subnet"

cidr_block_pvt_subnet        = "10.0.2.0/24"
availability_zone_pvt_subnet = "us-west-1c"
Name_pvt_subnet              = "somyadeep-private-subnet"

Name_igw       = "somyadeep-IGW"
route_cidr_block = "0.0.0.0/0"
Name_pub_rt    = "somyadeep-pub-RT"

eip_domain     = "vpc"
Name_eip       = "somyadeep-EIP"
Name_nat_gw    = "somyadeep-NAT-GW"
Name_pvt_rt    = "somyadeep-pvt-RT"
