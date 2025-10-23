# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_instance" "example" {
  ami                                  = "ami-0341d95f75f311023"
  associate_public_ip_address          = true
  availability_zone                    = "us-east-1a"
  instance_type                        = "t2.micro"
  key_name                             = "Ec2k"
  monitoring                           = false
  security_groups                      = ["launch-wizard-3"]
  subnet_id                            = "subnet-04d79af8cf0c97c2a"
  tags = {
    Name = "web-import"
  }
  vpc_security_group_ids      = ["sg-0c35f20858aab29ef"]
}
