provider "aws" {
  region = "us-east-1"
}

# creation of 03 ec2 (it will create with the same name.

/*
resource "aws_instance" "server1" {
  count = 3
  ami = "ami-0e58b56aa4d64231b"
  instance_type = "t2.micro"

  tags = {
    name = "dev-${count.index}" #{count.index} with the samme name while counting expl :server1-0, server1-1...
  }
}
*/

# creation of 03 ec2 (it will create with diffrent name

variable "instance_type" {
    type = list(string)
    default = [ "t2.micro" , "t3.small" ]
}
 resource "aws_instance" "name" {
    for_each = toset(var.instance_type)
    ami = "ami-0e58b56aa4d64231b"
    instance_type = each.key
    lifecycle {
      prevent_destroy = true  //to prevente people from destroying 
      create_before_destroy = true //to cancel the condition where we destroy before creating another one
    }
 }