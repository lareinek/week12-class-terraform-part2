provider "aws" {
  region = "us-east-1"
  alias = "dev"
  profile = "default"
}

provider "aws" {
  region = "us-east-2"
  alias = "staging"
  profile = "staging"
}

# this will be created in us-east-1
resource "aws_vpc" "vpc1" {
  cidr_block = "10.0.0.0/16"
  provider = aws.dev
  tags = {
    name = "east1-vpc"
  }
}

# this will be created in us-east-2
resource "aws_vpc" "vpc2" {
  cidr_block = "192.168.0.0/16"
  provider = aws.staging
    tags = {
    name = "east2-vpc"
  }
}