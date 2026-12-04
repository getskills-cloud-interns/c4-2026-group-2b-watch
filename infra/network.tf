# Discover the default VPC in the configured AWS account
data "aws_vpc" "default" {
  default = true
}

# Discover all subnets belonging to the default VPC
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}
