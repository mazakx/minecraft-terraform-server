data "aws_ami" "mc_svr_ami" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "image-id"
    values = ["ami-0d39f2b3d00abd1f0"]
  }
}


# Look up the default VPC
data "aws_vpc" "default_vpc" {
  default = true
}

# Apparently, there is no default subnet in the default VPC, so we need to look up the first subnet in the default VPC
data "aws_subnets" "default_vpc_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default_vpc.id]
  }
}

data "aws_subnet" "default_subnet" {
  id = data.aws_subnets.default_vpc_subnets.ids[0]
}