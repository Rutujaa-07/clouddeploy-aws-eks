
data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "clouddeploy_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "clouddeploy-vpc"
  }
}

resource "aws_internet_gateway" "clouddeploy_igw" {
  vpc_id = aws_vpc.clouddeploy_vpc.id

  tags = {
    Name = "clouddeploy-igw"
  }
}

resource "aws_subnet" "public" {
  count = 2

  vpc_id                  = aws_vpc.clouddeploy_vpc.id
  cidr_block              = "10.0.${count.index + 1}.0/24"
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name                                    = "clouddeploy-public-${count.index + 1}"
    "kubernetes.io/cluster/clouddeploy-eks" = "shared"
    "kubernetes.io/role/elb"                = "1"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.clouddeploy_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.clouddeploy_igw.id
  }

  tags = {
    Name = "clouddeploy-public-rt"
  }
}

resource "aws_route_table_association" "public" {
  count = 2

  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}
