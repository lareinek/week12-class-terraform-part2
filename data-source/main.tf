provider "aws" {
  region = "us-east-1"
}

data "aws_instance" "ec2" {
  instance_id = "i-0a444be928516f5de"
}

resource "aws_instance" "server1" {
  ami = data.aws_instance.ec2.ami
  instance_type = data.aws_instance.ec2.instance_type
  key_name = data.aws_instance.ec2.key_name
  availability_zone = data.aws_instance.ec2.availability_zone
}
